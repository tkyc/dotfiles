# Neovim Config

This directory is the source of truth for `~/.config/nvim`. The `update_dotfiles` tag in
the Ansible playbook (or `scripts/update.sh`) copies it into place. After you change a
file here, sync it to make the change active.

Leader key: `Space`.

## Search (Telescope)

| Keys | Action |
|---|---|
| `<leader>ff` | Find files. |
| `<leader>fg` | Search text in all files (live grep). |
| `<leader>fb` | Show open buffers. |
| `<leader>fh` | Search help tags. |

## LSP

These keys work only when a language server is attached. Mason installs `jdtls` (Java)
and `clangd` (C/C++).

| Keys | Action |
|---|---|
| `gd` | Go to the definition. |
| `gD` | Go to the declaration. |
| `gi` | Go to the implementation. |
| `gr` | Show the references. |
| `K` | Show the documentation for the symbol. |
| `<leader>rn` | Rename the symbol. |
| `<leader>ca` | Show code actions. Works in normal and visual mode. |
| `[d` | Go to the previous diagnostic and show it. |
| `]d` | Go to the next diagnostic and show it. |
| `<leader>e` | Show the diagnostics for the current line. |
| `<leader>q` | Put the diagnostics in the location list. |

## Git (gitsigns)

| Keys | Action |
|---|---|
| `]c` | Go to the next hunk. In diff mode, go to the next change. |
| `[c` | Go to the previous hunk. In diff mode, go to the previous change. |
| `<leader>hs` | Stage the hunk. |
| `<leader>hr` | Reset the hunk. |
| `<leader>hp` | Show the hunk. |
| `<leader>hb` | Show the full blame for the line. |
| `<leader>hd` | Show the diff between the file and the index. |

## General

| Keys | Action |
|---|---|
| `<C-h>` | Remove the search highlight. |

## Commands

| Command | Action |
|---|---|
| `:ClearMarks` | Delete all marks. This includes marks A-Z and 0-9. |
| `:PreviewMarkdown` | Show the current file with `glow` in a terminal. Width is 150. |
| `:BlinkOn` | Turn on autocomplete. |
| `:BlinkOff` | Turn off autocomplete. |
| `:BlinkToggle` | Change autocomplete from on to off, or from off to on. |

The autocomplete setting stays after you restart Neovim. A marker file in the state
directory keeps it.

### Ham (Google AI Mode chat)

| Command | Action |
|---|---|
| `:Ham` | Open the chat panel. If it is open, go to the input box. |
| `:Ham close` | Close the panel and stop the backend. |
| `:Ham toggle` | Open the panel if it is closed. Close it if it is open. |
| `:Ham tab` | Open the panel in a new tab. |
| `:Ham login` | Open Firefox to sign in to Google. Do this one time. |
| `:Ham clear` | Delete the conversation and start a new one. |
| `:Ham retry` | Ask the last question again. |
| `:Ham explain` | Explain the text you yanked last. |
| `:Ham cancel` | Stop the current question. |
| `:Ham <question>` | Ask your question about the text you yanked last. |
