From: "Zylanx" <Zylanx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: primus uses old version of nvidia driver marked as broken
Date: Thu, 25 Apr 2024 14:03:27 +0000
Message-ID: <306786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306786
X-GitHub-Login: Zylanx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I tried to update under unstable, it fails by trying to use an nVidia driver now marked as broken.
Primus uses two versions of the nVidia driver.
It needs both the 64-bit and 32-bit drivers, for 64-bit it uses the one from whatever linuxPackages_n is specified, for me this is nvidia-x11-550.xxx. For 32-bit it seems to use nvidia-x11-390.157 which is now marked broken.

Unsure how many people this will affect, or if I even need it in my configuration anyway, I have it added as an extra package to steam.

### Steps To Reproduce
Move to latest unstable and add primus to your packages.

### Notify maintainers

Unsure who to notify since this is a really old package.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 24.05 (Uakari), 24.05.20240213.35ff7e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(zyl): `""`
 - nixpkgs: `/nix/store/818hgwlhx8ygjilaj89za2nyfff6d8aj-source`


---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306786
