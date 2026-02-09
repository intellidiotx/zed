# VSCode → Zed Migration Summary

## Terminal Settings Comparison

| VSCode Setting | Value | Zed Equivalent | Status |
|----------------|-------|----------------|--------|
| `sendKeybindingsToShell` | `true` | Context-specific Terminal bindings | ✅ Configured |
| `allowMnemonics` | `false` | N/A (Zed has no menu mnemonics) | ✅ Not needed |
| `profiles.linux` | tmux/zsh/bash | Single shell config only | ⚠️ Limitation |
| `defaultProfile.linux` | `"tmux"` | `shell.with_arguments.program` | ✅ Migrated |
| Terminal args | `["new-session", "-A", "-s", "main"]` | `shell.with_arguments.args` | ✅ Migrated |
| Working directory | (default: project) | `"current_project_directory"` | ✅ Migrated |
| Dock position | (default: bottom) | `"dock": "bottom"` | ✅ Configured |
| Panel height | (default) | `"default_height": 320` | ✅ Configured |
| Alternate scroll | (default) | `"alternate_scroll": "on"` | ✅ Configured |
| Option as meta | (default: true) | `"option_as_meta": false` | ✅ Configured |
| Blinking | (default) | `"blinking": "terminal_controlled"` | ✅ Configured |

## Keybindings Comparison

### ✅ Fully Migrated (11/14)

| VSCode Binding | Action | Zed Equivalent |
|----------------|--------|----------------|
| `alt+e` | Quick Open | `file_finder::Toggle` |
| `ctrl+alt+m` | Maximize Panel | `workspace::ToggleZoom` |
| `alt+m alt+h` | Focus Left Group | `workspace::ActivatePaneInDirection Left` |
| `alt+m alt+j` | Focus Below Group | `workspace::ActivatePaneInDirection Down` |
| `alt+m alt+k` | Focus Above Group | `workspace::ActivatePaneInDirection Up` |
| `alt+m alt+l` | Focus Right Group | `workspace::ActivatePaneInDirection Right` |
| `alt+t alt+h` | Move Editor Left | `workspace::SwapPaneInDirection Left` |
| `alt+t alt+j` | Move Editor Below | `workspace::SwapPaneInDirection Down` |
| `alt+t alt+k` | Move Editor Above | `workspace::SwapPaneInDirection Up` |
| `alt+t alt+l` | Move Editor Right | `workspace::SwapPaneInDirection Right` |
| `ctrl+e` disabled | (disabled quick open) | Not needed (alt+e is primary) |

### ❌ Not Available in Zed (3/14)

| VSCode Binding | Action | Zed Status |
|----------------|--------|------------|
| `shift+enter` | Terminal line continuation (`\\\r\n`) | Zed bug [#33858](https://github.com/zed-industries/zed/issues/33858) |
| `alt+m alt+p` | Focus Previous Group | No equivalent action |
| `alt+m alt+n` | Focus Next Group | No equivalent action |

**Workaround for alt+m alt+p/n:** Use directional navigation (alt+m alt+h/j/k/l) instead.

## Additional Zed-Specific Settings

### Terminal Context Bindings (Already Configured)

```json
{
  "context": "Terminal",
  "bindings": {
    "alt-c": "terminal::Copy",
    "alt-v": "terminal::Paste",
    "alt-w": "pane::CloseActiveItem",
    "ctrl-j": ["workspace::ActivatePaneInDirection", "Up"]
  }
}
```

These override the default terminal behavior to match VSCode style.

## Optional Enhancements

You can add these to `settings.json` if desired:

```json
{
  "terminal": {
    // Font settings
    "font_family": "JetBrains Mono",
    "font_size": 14,
    "line_height": "comfortable",

    // Cursor settings
    "cursor_shape": "block",  // or "bar", "underline", "hollow"

    // Copy on select
    "copy_on_select": true,

    // Scrolling speed
    "scroll_multiplier": 3.0,

    // Python venv detection
    "detect_venv": {
      "on": {
        "directories": [".env", "env", ".venv", "venv"],
        "activate_script": "default"
      }
    }
  }
}
```

## Migration Completeness

- **Settings**: 10/11 (91%) - One limitation (multiple profiles)
- **Keybindings**: 11/14 (78%) - Three unavailable in Zed
- **Overall**: ✅ Near-identical workflow achieved

## Testing Checklist

- [ ] Open Zed, press `ctrl+j` → Terminal opens with tmux session "main"
- [ ] Close terminal, reopen → Reattaches to same session
- [ ] Press `ctrl+alt+m` → Panel maximizes/restores
- [ ] Press `alt+e` → File finder opens
- [ ] Press `alt+m alt+h` → Focus moves left
- [ ] Press `alt+t alt+h` → Pane swaps left
- [ ] Copy/paste in terminal with `alt+c`/`alt+v`
- [ ] Navigate between editor and terminal with `ctrl+j`

## References

- [Zed Terminal Documentation](https://zed.dev/docs/terminal)
- [Zed Keybindings Documentation](https://zed.dev/docs/key-bindings)
- [VSCode Migration Guide](https://zed.dev/docs/migrate/vs-code)
