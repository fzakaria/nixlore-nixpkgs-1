From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hqplayer-desktop: Fails to start as gcc libraries now under gcc13 (previously gcc12)
Date: Fri, 07 Jun 2024 09:48:31 +0000
Message-ID: <317977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317977
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
hqplayer4client fails to start as gcc libraries not available. When I changed gcc12.cc.lib to gcc13.cc.lib within buildInputs everything works as expected.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to start hqplayer4client

### Expected behavior
hqplayer4client runs

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.984.0b8e7a1ae5a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"23-05-23.05, nixos-24.05, unstable"`
 - channels(foo): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.984.0b8e7a1ae5a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"23-05-23.05, nixos-24.05, unstable"`
 - channels(foo): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317977
