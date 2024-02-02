From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MongoDB: Non Gsettings schemas are installed
Date: Fri, 02 Feb 2024 15:17:31 +0000
Message-ID: <285819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285819
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The application is crashing when trying to open a file

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to create a connection
2. In TLS/SSL Open a file
3. The application crashes

### Expected behavior
Supposed to open a file exploer

### Screenshots
```
(mongodb-compass:12752): GLib-GIO-ERROR **: 16:11:39.456: No GSettings schemas are installed on the system
[1]    12752 trace trap (core dumped)  mongodb-compass
```
### Additional context
Using KDE Plasma 5 under wayland

### Notify maintainers

@bryanasdev000
@r-ryantm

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
GitHub: https://github.com/NixOS/nixpkgs/issues/285819
