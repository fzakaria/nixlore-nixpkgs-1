From: "SoRoot" <SoRoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nxpmicro-mfgtools
Date: Sat, 28 Oct 2023 18:09:19 +0000
Message-ID: <264006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264006
X-GitHub-Login: SoRoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *nxpmicro-mfgtools* on current `nixos-unstable` .

### Build log
```
error: builder for '/nix/store/dypsybrwv3zqi08qa9227ql3967fjvmr-nxpmicro-mfgtools-1.5.125.drv' failed with exit code 1;
       last 10 log lines:
       > patching file libuuu/libcomm.h
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file libuuu/libcomm.h.rej
       > patching file uuu/buildincmd.h
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file uuu/buildincmd.h.rej
       For full logs, run 'nix log /nix/store/dypsybrwv3zqi08qa9227ql3967fjvmr-nxpmicro-mfgtools-1.5.125.drv'.
```
### Additional context

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(lukas): `""`
 - channels(root): `"nixos-22.11, small-22.11-small, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264006
