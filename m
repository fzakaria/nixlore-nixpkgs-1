From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature requiement: `pkg-config` support of `hdf5` series packages needed
Date: Fri, 17 Nov 2023 15:18:41 +0000
Message-ID: <268125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268125
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Actually not a bug, but a missing feature:
The `hdf5` series packages, including `hdf5` and `hdf5-cpp` miss `pkg-config` support.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p hdf5 -p pkg-config
2. `pkg-config --cflgas hdf5`
3. Error message is given "Package hdf5 was not found in the pkg-config search path..."

### Expected behavior
A clear and concise description of what you expected to happen.
Include and lib pathes should be returned by `pkg-config` command

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@markuskowa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.05 (Stoat), 23.05.4808.da4024d0ead5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268125
