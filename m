From: "spacebanana420" <spacebanana420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice fails to launch
Date: Sun, 31 Dec 2023 11:48:17 +0000
Message-ID: <277900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277900
X-GitHub-Login: spacebanana420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Libreoffice instances (writer, calc, etc) fail to launch. When launching the instances or trying to open a document file with them, the Libreoffice banner/loading bar shows up for a short moment and then goes away, no libreoffice process was hanging when I checked with htop. If you launch ```libreoffice``` through the terminal, there's no error output.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add ```libreoffice``` to your system packages
2. Attempt to launch Libreoffice

### Expected behavior
Libreoffice is supposed to load and open.

### Additional context
Package ```libreoffice-qt``` didn't work either.

### Notify maintainers
@7c6f434c

### Metadata
```console
[space@CirnOS:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 23.11 (Tapir), 23.11.2217.d02d818f22c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(space): `"nixos"`
 - channels(root): `"nixos-23.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277900
