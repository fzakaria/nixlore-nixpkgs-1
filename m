From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitkraken doesn't put bin in path
Date: Wed, 25 Oct 2023 19:19:56 +0000
Message-ID: <263403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263403
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gitkraken` should be in the path.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_UNFREE=1 nix-build '<nixpkgs>'  -A gitkraken`.
2. `cd result`.
3. `ls bin`.
4. `which gitkraken`.
5. Gitkraken is not found on `$PATH`.

### Expected behavior
`gitkraken. is found on `$PATH`.

### Notify maintainers
@xNWDD @evanjs @arkivm

### Metadata
```console
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info
copying path '/nix/store/l20acklwzc2ppm9qpx7p5xldqwv98a19-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"home-manager, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263403
