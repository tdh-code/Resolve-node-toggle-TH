# Node 1 Toggle for DaVinci Resolve


Hi, and welcome!

Here is the **Node 1 Toggle** script: two small Lua scripts that switch **node 1 off or on across every clip of your timeline in one click**. It's perfect for comparing your grade with and without your base correction (a CST, a LUT, a normalisation), or for quickly checking a look across a whole sequence. No more clicking through shots one by one.

## Install it in DaVinci Resolve (2 minutes)

1. **Download** `Node 1 - Disable.lua` and `Node 1 - Enable.lua` from this page.
2. **Copy both files** into the Resolve Scripts folder:
   - **Mac:** `~/Library/Application Support/Blackmagic Design/DaVinci Resolve/Fusion/Scripts/Utility/`
   - **Windows:** `%APPDATA%\Blackmagic Design\DaVinci Resolve\Support\Fusion\Scripts\Utility\`
   - **Linux:** `~/.local/share/DaVinciResolve/Fusion/Scripts/Utility/`
3. **Restart Resolve**, open your timeline and go to **Workspace > Scripts**. The two scripts are waiting for you there. Click one and you're done.

To see how many clips were changed, open **Workspace > Console**.

## Want to toggle another node?

Easy. Open either `.lua` file in any text editor (TextEdit, Notepad, VS Code…). Just below the header comments you'll find this line:

```lua
NODE = 1  -- change this number to target another node
```

Change the `1` to the node number you want (for example `NODE = 3`), save, and the script now targets that node on every clip. You can even keep several copies side by side, such as `Node 3 - Disable.lua`, so each one shows up as its own entry in the Scripts menu.

## Good to know

- Works with **DaVinci Resolve 19.1 and later**.
- Only the **active grade version** of each clip is changed.
- Group nodes (Pre-Clip / Post-Clip) and the timeline grade are not touched.
- Titles, generators and clips without that node are simply skipped.
- The node is **disabled, not deleted**: run the other script and everything comes back.

📄 **[Download the PDF guide](Resolve_Node_Toggle_Scripts_TH.pdf)**: install, change the node, toggle several nodes at once.

---

Made with care by **Thomas de Hemptinne**, Digital & Film Colorist, Brussels.
Need a colorist for your next project? 👉 [thomasdehemptinne.com](https://thomasdehemptinne.com)
