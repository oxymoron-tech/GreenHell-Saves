# Green Hell Saves

GreenHell Save Files Manipulator

As you know, in the Green Hell game, there are only 4 saving slots. That is really strange and hard for people who like explorations and not long stories and fights. So, here is a little helper for this :-)

**Tested on Windows 10 only!**

This is a batch command file that you should place in the folder where the save files are stored. On my computer, it's this path:

```
...\Steam\userdata\120327869\815370\remote
```

Then, you just need to run it by double-clicking. You'll see a "menu" with 3 options:

1. **Just Backup**
   - This option takes all save files and copies them to the `bkp/<timestamp>` folder.

2. **Backup to "Mode-Level" Folder**
   - This option is for more varied players who play Story, Survive, Coop, and all of them in different difficulty levels. In this option, you'll be asked to name the Mode, then name the Level. It creates a folder like this: `Story-Welcome`. But you can name it as you want—it's just a name that should mean something to you. If there are already files in this folder, it moves them to `bkp/<timestamp>`. This way, you can track all your changes and return to any stage later.

3. **Restore**
   - This option restores files from the "Mode-Level" folder with a prompt to override.

### General Notes

1. **Be Careful!**
   - This is just a file manipulation script. It doesn't know your intentions or expectations.

2. **Start with Backup**
   - Because of the first note above, I suggest starting any procedure with option #1 - Just Backup. It saves the current files aside, and you can restore them physically and manually anytime later if something goes wrong.

3. **Pay Attention to Steam Cloud Sync**
   - It can be a mess when you override files physically, and then Cloud Sync can get confused. Especially if you have more than one computer connected to this Steam account. Anyway, pay attention and be careful!

4. **Customization**
   - This script was written for personal use and works for me. It wasn't made to be universal, "fool-proof," or cross-platform. If you want to change it—do it! :-) If it becomes something good for someone else, share it.

---

Happy gaming to all of you!

**Oxymoron Tech :-)**
