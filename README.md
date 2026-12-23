# oh-my-rex

Small Lua scripts for [Rex](https://www.superlogical.com/rex/docs). One file per script, load only what you use.

| Script | Action | What it does |
|---|---|---|
| `omr/bg.lua` | `bg` | Runs a command in a new window without leaving the current one. The window keeps its output until you close it. |

## Setup

```sh
git clone https://github.com/luiz0451/oh-my-rex.git ~/.config/rex/oh-my-rex
```

Add to `~/.config/rex/init.lua`:

```lua
package.path = os.getenv("HOME") .. "/.config/rex/oh-my-rex/?.lua;" .. package.path

require("omr.bg").setup()
-- require("omr.bg").setup({ key = "alt+cmd+b" }) -- optional shortcut
```

Then validate and reload:

```sh
rex config check
rex config reload
```

## Usage

```sh
rex do bg cmd="npm test"
```

Without `cmd`, Rex prompts for the command.
