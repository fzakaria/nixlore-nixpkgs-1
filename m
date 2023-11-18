From: "KodyVB" <KodyVB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Betterbird not minimizing to system tray
Date: Sat, 18 Nov 2023 22:23:02 +0000
Message-ID: <268383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268383
X-GitHub-Login: KodyVB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When Betterbird is minimized with the "When Betterbird is minimized, move it to the tray" option enabled, it minimizes to KDE Plasma's Icons-only Task Manager, instead. This was tested on both v102.15 from NixOS 23.05 and v115.3.2 from Unstable, both using Home Manager.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Betterbird
2. Enable the "When Betterbird is minimized, move it to the tray" option
3. Minimize Betterbird

### Expected behavior
Betterbird minimizes to the system tray

### Actual behavior
Betterbird minimizes to the task bar instead

### Additional context
I asked somebody else to try it, and it behaved as expected when they initially installed it as v102.15, but when they tried it on v115.3, they had the same issue.
When I first installed Betterbird, I also uninstalled Thunderbird, so maybe the bug only happens when you're going from one version of TB/BB to another? Or maybe that's a red herring, I'm not totally sure, just thought it might be good to know.

### Notify maintainers

@SuperSandro2000 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
  /nix/store/gv2cl6qvvslz5h15vqd89f1rpvrdg5yc-stdenv-linux
copying path '/nix/store/gv2cl6qvvslz5h15vqd89f1rpvrdg5yc-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.4335.898cb2064b6e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(kody): `"home-manager-23.05.tar.gz, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268383
