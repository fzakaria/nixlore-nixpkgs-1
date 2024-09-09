From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot add lines manually to `/etc/lvm/lvm.conf`
Date: Mon, 09 Sep 2024 11:40:36 +0000
Message-ID: <340752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340752
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have a particular issue in my system that the [Arch Linux forums state](https://bbs.archlinux.org/viewtopic.php?pid=1846729#p1846729) that it can be fixed by adding to `/etc/lvm/lvm.conf`:

```
lvmetad = 0
```

I cannot do that elegantly today with the way `lvm.nix` is built. Ccing people who edited that file in the past:

@ajs124 @lilyinstarlight 

EDIT NOTE: The ArchLinux issue described in the link above didn't exactly got fix by adding that line to `lvm.conf` - it cause my reboot to never happen. I'll reside to never rebooting in the meantime (only poweroff) :(.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340752
