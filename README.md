# scoop-bucket

Scoop bucket for [marin](https://github.com/fastsnowy/marin) (Windows x86_64).

```powershell
scoop bucket add marin https://github.com/fastsnowy/scoop-bucket
scoop install marin
```

`bucket/marin.json` follows the latest marin release: the `update` workflow runs `update.sh` every 6 hours, installs the manifest on Windows, and commits the new version and checksum.
