From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-rebuild switch` fails with `Out of memory: Killed process...`
Date: Thu, 30 Nov 2023 20:49:17 +0000
Message-ID: <271280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271280
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce

Run `nixos-rebuild switch`

### Expected behavior

The system to update

### Screenshots

![IMG20231130213959](https://github.com/NixOS/nixpkgs/assets/25768714/6ae04f59-8429-4371-a5e5-be58ab9cc1c3)

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.05 (Stoat), 23.05.4981.5b528f99f73c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271280
