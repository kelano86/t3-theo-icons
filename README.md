# T3 Theo icons

Seven Theo faces to replace your T3 Code icon.

![Seven Theo icons for T3 Code](docs/t3-theo-icons.png)

| LGTM | Read the diff | Still thinking | Yolo mode | Prod is down | Rate limited | Out of office |
| --- | --- | --- | --- | --- | --- | --- |
| <img src="icons/png/lgtm.png" width="96" alt="LGTM"> | <img src="icons/png/read-the-diff.png" width="96" alt="Read the diff"> | <img src="icons/png/still-thinking.png" width="96" alt="Still thinking"> | <img src="icons/png/yolo-mode.png" width="96" alt="Yolo mode"> | <img src="icons/png/prod-is-down.png" width="96" alt="Prod is down"> | <img src="icons/png/rate-limited.png" width="96" alt="Rate limited"> | <img src="icons/png/out-of-office.png" width="96" alt="Out of office"> |

![The Still thinking icon in a Mac dock](docs/t3-dock.png)

## Windows

Download this repo (**Code → Download ZIP**), unzip it, open PowerShell in the folder and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 still-thinking
```

Swap `still-thinking` for `lgtm`, `read-the-diff`, `yolo-mode`, `prod-is-down`, `rate-limited` or `out-of-office`.

It changes the icon on your T3 Code shortcuts (taskbar, Start menu, desktop) and leaves the app itself alone. To go back:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Reset
```

**By hand:** right-click T3 Code in the taskbar, right-click its name, then Properties → Change Icon → Browse, and pick a file from `icons/ico`.

If the old icon sticks, unpin T3 Code and pin it again. A T3 Code update may bring the original back; run the script again.

## Mac

1. Open a file from `icons/png` in Preview, then press ⌘A and ⌘C.
2. In Applications, select T3 Code and press ⌘I.
3. Click the small icon at the top left of the info window and press ⌘V.
4. Quit and reopen T3 Code.

## Credits and rights

A fan-made joke, not affiliated with or endorsed by Theo or T3. The photos come from the thumbnails on [Theo's YouTube channel](https://www.youtube.com/channel/UCbRP3c757lWg9M-U7TyEkXA) and belong to their owner, so they're not covered by the licence here. App logos in the dock picture belong to their companies. Theo, if you'd like this taken down, open an issue and it's gone.

`install.ps1` is MIT licensed.
