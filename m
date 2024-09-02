From: "clanktron" <clanktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nwg-dock missing hotspot.css in /usr/share
Date: Mon, 02 Sep 2024 00:21:19 +0000
Message-ID: <338907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338907
X-GitHub-Login: clanktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nwg-dock should come with a hotspot.css in its /usr/share. The hotspot.css ensures the dock's hotspot is invisible, without this file it takes on the background color of the dock.

### Steps To Reproduce
Steps to reproduce the behavior:
- install and run nwg-dock in the nixos-unstable channel
```
$ nwg-dock -nows -p left -d -hd 100000
INFO[0000] Starting in autohiDe mode
INFO[0000] Neither 'nwg-drawer' nor 'nwggrid' command found, and no other launcher specified; hiding the launcher button.
INFO[0000] Using style: /home/clayton/.config/nwg-dock/style.css
ERRO[0000] <broken file>:1:0Failed to import: Error opening file /usr/share/nwg-dock/hotspot.css: No such file or directory
```
### Notify maintainers
@dit7ya

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
clayton@nixos ~/D/r/c/dotfiles (main)> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.11 (Vicuna), 24.11pre664135.5e0ca22929f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338907
