From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oculante: GLib-GIO-ERROR **: 18:06:07.730: No GSettings schemas are installed on the system
Date: Tue, 24 Oct 2023 16:21:54 +0000
Message-ID: <263176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263176
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When i click the folder icon in the top left, no File Picker is displayed and `oculante` crashes about half a second later with

```
(oculante:70227): GLib-GIO-ERROR **: 18:06:07.730: No GSettings schemas are installed on the system
fish: Job 1, 'oculante IMG_20221117_133830.jpg' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

I am on NixOS unstable and running `hyprland` with a minimal setup.

I guess that i have to enable some NixOS option but i don't know which one and i think that the package should work out of the box.

### Notify maintainers
@dit7ya @figsoda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11pre537656.7c9cc5a6e5d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos"`
 - channels(sperber): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263176
