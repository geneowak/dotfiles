-- Migrated from tmux, Ghostty and iTerm2.

-- tmux (prefix ctrl+space)
rex.bind("ctrl+space>ctrl+space", "pane.send_key", { key = "ctrl+space" })

-- Stands in for bind -r: ctrl+space then r enters, enter or escape leaves.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+space>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.bind("ctrl+space>ctrl+p", "client.tab.previous")
rex.bind("ctrl+space>ctrl+n", "client.tab.next")
rex.bind("ctrl+space>h", "pane.focus", { direction = "left" })
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("ctrl+space>j", "pane.focus", { direction = "down" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("ctrl+space>k", "pane.focus", { direction = "up" })
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("ctrl+space>l", "pane.focus", { direction = "right" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })
rex.bind("ctrl+space>n", "client.tab.next")
rex.bind("repeat/n", "client.tab.next")
rex.bind("ctrl+space>p", "client.tab.previous")
rex.bind("repeat/p", "client.tab.previous")
rex.bind("ctrl+space>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+space>-", "pane.split", { direction = "down" })
rex.bind("ctrl+space>c", "client.tab.new")
rex.bind("ctrl+space>shift+f", "client.tab.new")
rex.bind("repeat/shift+f", "client.tab.new")

-- Ghostty
rex.bind("cmd+c", "pane.copy")
rex.bind("cmd+v", "pane.paste")
rex.bind("shift+insert", "pane.paste")
rex.bind("ctrl+enter", "pane.send_key", { key = "ctrl+enter" })
rex.bind("shift+enter", "pane.send_key", { key = "shift+enter" })
rex.bind("ctrl+tab", "pane.send_key", { key = "ctrl+tab" })
rex.bind("ctrl+shift+tab", "pane.send_key", { key = "ctrl+shift+tab" })

-- iTerm2
rex.bind("ctrl+t", "client.tab.new")
rex.bind("cmd+left", "pane.focus_previous")
rex.bind("cmd+right", "pane.focus_next")
rex.bind("shift+cmd+left", "client.tab.move", { direction = "backward" })
rex.bind("shift+cmd+right", "client.tab.move", { direction = "forward" })
