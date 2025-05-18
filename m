From: "GsakuL" <GsakuL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: render/ui problems with Librewolf
Date: Sun, 18 May 2025 13:57:45 +0000
Message-ID: <408400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408400
X-GitHub-Login: GsakuL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since some days, I've got several very annoying  problems:
- i cannot open the "hamburger menu" in thunderbird. I can click the button, it lights up, but no menu appears
- same with extensions in Librewolf
  - ![Image](https://github.com/user-attachments/assets/a98b397a-3417-4b9e-a6ae-c729c44ad3c2)
- Librewolfs hamburger menu opens only after the second click
- sometimes librewolf windows are completely transparent (only shadow visible)
  - this happens to new windows, or to windows restored from the previous session
- the tab list dropdown does not open image
  - ![Image](https://github.com/user-attachments/assets/afc39f38-b624-4646-95cc-d2fec5a20f58)
- some webpages (some known to be reproducible) randomly have sometimes just the page background, sometimes everything in certain random sections completely transparent, showing other apps/desktop through librewolf 
  - ![Image](https://github.com/user-attachments/assets/54479b6f-f00e-4dd1-8e13-29ee5b0371c4)
- at first i only suspected librewolf, and made an issue: https://codeberg.org/librewolf/issues/issues/2489
  - however its not reproducible
- and since now thunderbird is also affected, i suspect it may have something to do with something different (kde/plasma/kwin, gpu drivers, my configuration as a whole?)

my config can be found here: https://github.com/GsakuL/mynix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/408400
