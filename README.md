# ShardKeeper







A lightweight WoW addon for **OctoWoW** (client 1.18.1) that manages soul shards for warlocks. The addon automatically keeps your Soul Shards capped at a number you choose. Once you go over the cap, the extra shards are deleted automatically.

## 

## Features



* Set any shard cap with a simple slash command
* Automatically trims overflow as you collect shards (watches bag updates)
* Saves your cap **per character**
* Silent by design — no chat spam during normal play

## 

## Installation



1. Download the latest release and extract it.
2. Place the <ShardKeeper> folder into your <AddOns> directory:
your OctoWoW folder\\Interface\\AddOns\\ShardKeeper



You should end up with:
\\Interface\\AddOns\\ShardKeeper\\ShardKeeper.lua
\\Interface\\AddOns\\ShardKeeper\\ShardKeeper.toc

3. Restart the game, or type `/reload` if you're already logged in.
4. At character select, click **AddOns** and make sure ShardKeeper is enabled. If it shows as out of date, tick **"Load out of date AddOns."**





## Usage



|Command|Effect|
|-|-|
|/sk (number) |Set the cap to (any number; saved per character)|
|/sk|Show your current cap|

The default cap is 10. After that, it trims automatically whenever your shard count goes over.

## 

## Notes

* **Warlock only** — the addon does nothing on other classes.
* **Permanent deletion:** shards removed over the cap are destroyed, not stored. This is the intended behavior.
* Built and tested on OctoWoW client **1.18.1 (build 7272)**.
* **Made by Varsith**

## 

## License

Released under the MIT License. See [LICENSE](LICENSE).

