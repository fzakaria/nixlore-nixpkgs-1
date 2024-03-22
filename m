From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: lshw fails to build when withGUI = true is set
Date: Fri, 22 Mar 2024 14:16:58 +0000
Message-ID: <298054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298054
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lshw` fails to build when `withGUI = true` is set.
```
    (pkgs.lshw.override {
      withGUI = true;
    })
```
There is already a pull request fot this: https://github.com/NixOS/nixpkgs/pull/253768

GTK+ graphical user interface for lshw (gtk-lshw)

Check:
https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/tools/system/lshw/
https://ezix.org/project/wiki/HardwareLiSter#Applications
https://github.com/lyonel/lshw

![gtk-lshw](https://github.com/NixOS/nixpkgs/assets/4227548/69e9abf6-6862-448e-8b78-da62c3da9096)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298054
