From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DaVinci Resolve unstable (v18.5.1) - `GLIBC_2.2.5' not found
Date: Sat, 04 Nov 2023 15:30:26 +0000
Message-ID: <265476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265476
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Today I updated the unstable channel on my PC because I was running DaVinci Resolve v18.1.4 and  v18.5.1 is already available which I need to use my projects as they were created on v18.5.1 (Windows).
But when I run `davinci-resolve` I see this error message.
```
/nix/store/5m27rxn5mnrr55wwqijg4cfcrcvg7z13-davinci-resolve-18.5.1/bin/resolve: /nix/store/5m27rxn5mnrr55wwqijg4cfcrcvg7z13-davinci-resolve-18.5.1/libs/libcrypto.so.1.1: version `GLIBC_2.2.5' not found (required by /nix/store/5m27rxn5mnrr55wwqijg4cfcrcvg7z13-davinci-resolve-18.5.1/libs/libaprutil-1.so.0)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Get DaVinci Resolve from the unstable channel
2. Run it using `davinci-resolve`

### Expected behavior
DaVinci Resolve should open.

### Screenshots
Unnecessary

### Additional context
Nothing

### Notify maintainers
@davidak

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.20230819.4cdad15`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(pasca): `""`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265476
