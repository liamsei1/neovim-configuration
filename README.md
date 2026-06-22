```markdown
# ⚡ Liam's Neovim Configuration

A high-performance, modular IDE experience built on Neovim, optimized for rapid text navigation, text-replacement workflows, and clean workspace management.

---

## 📦 System Prerequisites

This configuration relies on a few modern CLI tools to manage plugins, execute lightning-fast text searches (`Telescope`), and parse code grammar (`Treesitter`).

### Install Dependencies (Ubuntu/Debian)
```bash
# Update package lists
sudo apt update

# Install Neovim core compilers, engines, and ripgrep text-search utility
sudo apt install -y neovim git curl ripgrep fd-find build-essential unzip

```

---

## 🚀 Installation & Deployment

To deploy this configuration on a new machine or cloud VM, back up your current settings and clone this repository directly into your system's XDG config directory.

### 1. Clear Existing Configuration (Safe Backup)

```bash
# Backup existing files if they exist
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null

```

### 2. Clone the Repository

```bash
# Create target folder
mkdir -p ~/.config

# Clone your configuration
git clone https://github.com/liamsei1/neovim-configuration.git ~/neovim-configuration
# (Adjust this path if you move your nvim files into a dedicated repo!)
cp -r ~/configuration/nvim ~/.config/nvim

```

### 3. Initialize

Open Neovim. The package manager will automatically bootstrap, pull down configured plugins, and compile parsers:

```bash
nvim

```

---

## ⌨️ Essential Hotkeys & Workflows

Below are the foundational navigation and search mappings configured to make editing fluid.

### 🔍 Search & Navigation (`Telescope`)

| Keybinding | Action | Description |
| --- | --- | --- |
| `<leader> ff` | **Find Files** | Fuzzy find files across the entire active workspace directory. |
| `<leader> fg` | **Live Grep** | Search for specific strings/text inside files using `ripgrep`. |
| `<leader> fb` | **Find Buffers** | List and switch between currently open text buffers. |

### 📝 Text Manipulation & Globals

* **Project-wide Replacement:** Avoid tedious manual edits by utilizing global substitutions (`:%s|old|new|g`) or calling multi-file regex parsing outside the editor using `ripgrep` or `sd`.
* **Delimiter Splitting:** Subscriptions and paths handling favor custom delimiters (like `|`) over backslashes to bypass escape hell on complex machine directories.

---

## 📁 File Structure

```text
~/.config/nvim/
├── init.lua          # Core entry point (basic options & engine execution)
└── lua/
    └── custom/
        ├── plugins.lua   # Plugin declarations (Lazy.nvim setup)
        ├── remaps.lua    # Global keymaps and editor behavior overrides
        └── sets.lua      # Editor options (line numbers, tab spaces, padding)

```

> 💡 **Pro-Tip:** If adding local, non-tracked settings, add them under a local untracked directory or configure machine-specific configurations directly inside the `init.lua` entry hook.

```

### 🛠️ Customization Notes for You:
* **The Repository Path (Step 2):** If your Neovim files live inside your `zsh-config` repository as a subfolder, the command `cp -r ~/zsh-config/nvim ~/.config/nvim` works perfectly. If you decide to separate Neovim into its own isolated GitHub repository later, you can swap that out with a direct `git clone <your-new-repo> ~/.config/nvim`.
* **Package Manager Adjustments:** If you're running a specific package manager engine (like **Lazy.nvim** or **Packer**), you can easily add its name right under the "Initialization" paragraph to track exactly how it builds!

```
