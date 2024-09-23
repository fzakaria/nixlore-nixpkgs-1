From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: klayout segfault
Date: Mon, 23 Sep 2024 11:55:56 +0000
Message-ID: <343946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343946
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A segfault accessing address 0x10 happens immediately when klayout is executed. 

### Steps To Reproduce

`nix run nixpkgs#klayout` or run `klayout` in `nix-shell -p klayout`

[klayout.log](https://github.com/user-attachments/files/17097058/klayout.log)

### Additional context

nixpkgs klayout was recently upgraded in #332860

### Notify maintainers

@knedlsepp 

@donn have you run into this?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11pre671089.d0e1602ddde6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-23.05-23.05"`
 - channels(emil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343946
