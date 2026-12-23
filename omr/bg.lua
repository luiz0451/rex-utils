-- omr.bg: run a command in a background window that keeps its output until you close it
local M = {}

local function working_dir(block_id)
  if not block_id then return end
  local process = rex.block.call("com.superlogical.terminal", "process", { block_id = block_id })
  return process and process.foreground and process.foreground.cwd
end

function M.setup(opts)
  rex.action{
    name        = "bg",
    title       = "Run in Background",
    description = "Run a command in a new window without leaving this one",
    keywords    = "bg background run detach tmux",
    args        = { cmd = "string?" },
    run = function(ctx, args)
      local cmd = args.cmd or rex.ui.input{ title = "Run in Background", confirm = "Run" }
      if not cmd or cmd:match("^%s*$") then return end

      local window, err = rex.session.new_window{
        window_label = cmd:sub(1, 128),
        focus        = false,
        layout       = rex.layout.block{
          flavor  = "com.superlogical.terminal.shell",
          options = {
            -- SHELL is read inside the terminal: the Rex server may see a different one.
            -- -i loads aliases and functions.
            command = { "sh", "-c", 'exec "$SHELL" -ic "$1"', "sh", cmd },
            cwd     = working_dir(ctx.block_id),
            exit    = { on_completion = false },
          },
        },
      }
      if err ~= nil then error(err, 0) end
      return { window_id = window.window_id }
    end,
  }

  if opts and opts.key then rex.bind(opts.key, "bg") end
end

return M
