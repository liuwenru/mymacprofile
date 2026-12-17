# 💤 LazyVim

A starter template for [LazyVim](https://github.com/LazyVim/LazyVim).
Refer to the [documentation](https://lazyvim.github.io/installation) to get started.

## tmux 中用鼠标复制

在 tmux 里的 Neovim 中左键拖选，松开后会通过 OSC 52 把选区复制到桌面终端所在系统的剪贴板，并保留选区高亮。
例如在 Mac 上用 Ghostty SSH 到 Linux、进入 tmux 后运行 `nvim`，复制后可在 Mac 上用 `⌘V` 粘贴。

桌面终端必须允许 OSC 52 写入；每一层 tmux 都需要 `set-clipboard on`，并能识别其外层终端的剪贴板能力。
仓库里的 Ghostty 配置和 tmux 3.8 配置已满足这些条件。若未复制成功，先在 tmux 内用
`tmux show-options -s set-clipboard` 确认实际会话的设置；如果看到 `off` 或 `external`，Neovim 发出的写入不会被转发。
参考 [Neovim OSC 52 文档](https://neovim.io/doc/user/provider.html#clipboard-osc52) 和
[tmux 剪贴板文档](https://github.com/tmux/tmux/wiki/Clipboard)。
