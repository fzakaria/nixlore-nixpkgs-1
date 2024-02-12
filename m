From: "jarrodsfarrell" <jarrodsfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `codium` dumps core when using Wayland
Date: Mon, 12 Feb 2024 21:23:07 +0000
Message-ID: <288391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288391
X-GitHub-Login: jarrodsfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[/pkgs/applications/editors/vscode/vscodium.nix@nixpkgs-unstable:905fa50](https://github.com/NixOS/nixpkgs/blob/2d627a2a704708673e56346fcb13d25344b8eaf3/pkgs/applications/editors/vscode/vscodium.nix)
### Describe the bug
Trying to run `codium` with a desktop configured with `environment.sessionVariables.NIXOS_OZONE_WL = "1"` to permit `codium` to use Wayland causes a core dump. Running with `WAYLAND_DISPLAY= codium` to force XWayland fallback results in `codium` able to launch. 

### Additional context
[core-dump.log](https://github.com/NixOS/nixpkgs/files/14251015/core-dump.log)
Using `vscodium-fhs` in a system-declared configuration.

### Notify maintainers
@synthetica @bobby285271 @ludovicopiero

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05pre582649.d934204a0f8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(jarrod): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288391
