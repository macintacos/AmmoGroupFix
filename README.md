# AmmoGroupFix

AmmoGroupFix puts every ammo item, and the recipe that makes it, in the Ammo tab that the
[AmmoGroup](https://mods.factorio.com/mod/AmmoGroup) mod adds. Some mods re-sort items after
AmmoGroup runs and pull pistol magazines, cannon shells, rockets, and other ammo back into the
Combat tab or other tabs. AmmoGroupFix loads after those mods and moves the ammo back.

## Requirements

You need Factorio 2.1, the AmmoGroup mod, and git.

AmmoGroupFix already handles these mods:

- `factorio_qol_age_resorted_items` moves the base-game and Space Age ammo into its own rows
  in the Combat tab.
- `RegularRecipeList-Compatible_with_AAI` moves the Ironclad mod's mortar bombs into the Combat
  tab.
- `chemistry-tab` moves flamethrower ammo into the Chemistry tab.

You don't need any of these three mods. AmmoGroupFix works the same without them.

## Install

Clone this repo into your Factorio mods folder, then restart Factorio.

### Find your mods folder

The folder depends on your OS and how you installed Factorio.

| Platform                           | Mods folder                                                                                       |
| ---------------------------------- | ------------------------------------------------------------------------------------------------- |
| macOS, Steam or factorio.com       | `~/Library/Application Support/factorio/mods`                                                     |
| Linux, Steam                       | `~/.factorio/mods`                                                                                |
| Linux, Steam from Flatpak          | `~/.var/app/com.valvesoftware.Steam/.factorio/mods`                                               |
| Linux, `.tar.xz` from factorio.com | `mods` inside the `factorio` folder you extracted, for example `~/factorio/mods` if you extracted it in your home folder |

On Linux, if you're not sure which applies, this command prints every mods folder in your home
directory where Factorio has run at least once:

```sh
find ~ -name mod-list.json -path '*/mods/*' 2>/dev/null
```

### Clone the repo

Clone it under the name `AmmoGroupFix`, because Factorio only loads an unzipped mod from a
folder named after the mod.

On macOS:

```sh
git clone https://github.com/macintacos/AmmoGroupFix.git "$HOME/Library/Application Support/factorio/mods/AmmoGroupFix"
```

On Linux with Steam:

```sh
git clone https://github.com/macintacos/AmmoGroupFix.git "$HOME/.factorio/mods/AmmoGroupFix"
```

For Flatpak Steam or the `.tar.xz` build, replace the path with your mods folder from the table,
followed by `/AmmoGroupFix`.

Then restart Factorio. **AmmoGroup Fix** shows up enabled under **Mods**, because Factorio turns
on a newly installed mod by default.

## Update

Pull the latest commits, then restart Factorio:

```sh
cd "<your mods folder>/AmmoGroupFix"
git pull
```

## Remove

Delete the `AmmoGroupFix` folder from your mods folder, then restart Factorio:

```sh
rm -rf "<your mods folder>/AmmoGroupFix"
```

## Ammo still shows up in another tab

Another mod moves ammo after AmmoGroupFix runs. Add that mod to the dependencies in
`info.json` so AmmoGroupFix loads after it:

1. Find the mod's name. It is the `name` field in that mod's `info.json`. For a zipped mod, it
   is also the zip's file name without `_<version>.zip`: `chemistry-tab_0.5.2.zip` is the mod
   `chemistry-tab`.
2. Add `"(?) <mod name>"` as a new entry at the end of the `dependencies` list in this repo's
   `info.json`. To add a mod named `example-mod`, the list's last lines become:

   ```json
       "(?) chemistry-tab",
       "(?) example-mod"
     ]
   ```

   The `(?)` makes it a hidden optional dependency: Factorio loads AmmoGroupFix after that mod,
   but doesn't require it or show it in the mod's dependency list.
3. Restart Factorio.
4. Commit the change. While the edit stays uncommitted, `git pull` stops with an error whenever
   `info.json` has also changed upstream. To ship the dependency to everyone, push the commit if
   you have push access, or open an issue on this repo.
