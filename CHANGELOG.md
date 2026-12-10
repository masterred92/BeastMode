## 1.1.2
- KennyShared 2.0.1: settings load safely after going back to an older version of the addon; saved data from a newer version no longer causes a Lua error on login.

## 1.1.1

- Preserve observed fight history across rapid pulls and resets. Bind damage-meter reads to a single observed session and leave ambiguous readings unavailable.

# Changelog

## 1.1.0
- `/bmode history` displays recent pet and hawk observations, retaining up to 100 fights across session resets. Unavailable split damage remains unknown; duplicate finishes are ignored.

## 1.0.0
- First release for WoW: Forever (Interface 16001, client 1.60.1).
- Pet name, family and happiness (green / yellow / red), next to Blizzard's pet frame, never replacing it.
- Flash and count for every pet ability (with the ability's name) and for Summon Hawk (all ranks), per fight and session.
- After each fight: Blizzard's own damage-meter split of you, your pet and your Hawk, for the fight and the session, or "counting pet casts only".
- Green-and-leather box with talent-tree accents. A hawk screech on Summon Hawk, on every pet ability, or off. Built-in game sounds only.
- Movable, resizable and lockable box (240x150 below the middle of the screen), only shown on Hunters. `/bmode debug`, `/bmode meter`, `/bmode report`.
