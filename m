From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitKraken: No GSettings schemas are installed on the system
Date: Fri, 02 Feb 2024 15:20:36 +0000
Message-ID: <285820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285820
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The application is crashing when trying to open a file

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to open a repository
3. The application crashes

### Expected behavior
Supposed to open a file exploer

### Screenshots
```
(gitkraken:19878): GLib-GIO-ERROR **: 16:18:39.045: No GSettings schemas are installed on the system
[1]    19878 trace trap (core dumped)  gitkraken
```
### Additional context
Using KDE Plasma 5 under wayland

### Notify maintainers

@nicolas-goudry

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.2, NixOS, 24.05 (Uakari), 24.05pre577948.97b17f32362e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixpkgs"`
 - channels(ciflire): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285820
