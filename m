From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: or-tools
Date: Wed, 17 Jul 2024 20:23:27 +0000
Message-ID: <328014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328014
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix shell nixpkgs#or-tools -L`

### Build log

See [hydra](https://hydra.nixos.org/build/264601662/nixlog/1) but in brief:

```
  The link interface of target "re2::re2" contains:

    absl::absl_check
```

### Additional context

Discovered as trying to use pkgs.openroad

### Notify maintainers

@andersk 

### Metadata

```console
emil@fridge ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.35, NixOS, 24.11 (Vicuna), 24.11pre652902.693bc46d169f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-23.05-23.05"`
 - channels(emil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328014
