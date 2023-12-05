From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cuneiform (1.1.0) broken on 23.11 and unstable
Date: Tue, 05 Dec 2023 18:41:56 +0000
Message-ID: <272319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272319
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running cuneiform results in a shared-library load error

### Steps To Reproduce
Steps to reproduce the behavior:
1. 23.11 *or* nixpkgs unstable
2. `nix-shell -p cuneiform`
3. run `cuneiform`

Will get error:
```console
cuneiform: error while loading shared libraries: libcuneiform.so.0: cannot open shared object file: No such file or directory`
```

### Expected behavior
The program will run

### Notify maintainers

@7c6f434c 

### Metadata


```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.20231201.5de0b32`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(aidenn): `""`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272319
