From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak cannot find system fonts
Date: Mon, 30 Sep 2024 14:14:12 +0000
Message-ID: <345517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345517
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Flatpak cannot find system fonts 


### Steps To Reproduce
Steps to reproduce the behavior:
1. Run epiphany (https://flathub.org/apps/org.gnome.Epiphany)
2. See `ㇰ ㇱ ㇲ ㇳ ㇴ 㐀 㐁 㐂 㐃 㐄 㐅 가 각 갂 갃 간`
https://www.cogsci.ed.ac.uk/~richard/unicode-sample-3-2.html for more sample
### Expected behavior
It should find the fonts

### Screenshots
![image](https://github.com/user-attachments/assets/0e2f0122-5dd6-4873-a0d6-07e09cc9cb98)

### Additional context
I recently found out about #262462 so I removed the binding to `/usr/share/fonts`, but the tofu.


### Notify maintainers

@getchoo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
> nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/fpivx4sjcp2vk4rp9nhliln5cwcp3kc6-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9-zen1, NixOS, 24.11 (Vicuna), 24.11.20240926.1925c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/honnip/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/honnip/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/honnip/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/honnip/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/honnip/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/3ikv13zc43aavd5gg9bgsr5wga8l4z1z-gnome-settings-daemon-46.0/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cfl6rqw64ndbh2m0qapg410jf4xmycia-lix-2.91.0/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fpivx4sjcp2vk4rp9nhliln5cwcp3kc6-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345517
