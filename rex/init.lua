-- package.config is a built-in string whose first character is the path separator
local is_windows = package.config:sub(1, 1) == '\\'

if is_windows then
  rex.unbind('ctrl+d')
  rex.unbind('ctrl+v')
end

rex.bind('ctrl+a>k', 'session.switch')

rex.bind('ctrl+a>shift+9', 'session.previous')
rex.bind('ctrl+a>shift+0', 'session.next')

rex.bind('ctrl+a>c', 'client.tab.new')
rex.bind('ctrl+a>n', 'client.tab.next')
rex.bind('ctrl+a>p', 'client.tab.previous')

rex.bind('ctrl+a>shift+5', 'pane.split', { direction = 'right' })
rex.bind("ctrl+a>shift+'", 'pane.split', { direction = 'down' })
rex.bind('ctrl+a>z', 'pane.zoom')
rex.bind('ctrl+a>x', 'pane.close')
rex.bind('ctrl+a>o', 'pane.focus_next')
rex.bind('ctrl+a>[', 'pane.copy_mode.enter')

rex.bind('ctrl+a>ctrl+a', 'pane.send_key', { key = 'ctrl+a' })
