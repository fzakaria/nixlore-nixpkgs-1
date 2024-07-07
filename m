From: "GearKite" <GearKite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmrig-mo: can't enable Cuda backend (libxmrig-cuda.so missing)
Date: Sun, 07 Jul 2024 10:24:03 +0000
Message-ID: <325227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325227
X-GitHub-Login: GearKite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting `"cuda": true` in the config or running with `--cuda` doesn't enable Cuda: 
```console
* CUDA         disabled (/nix/store/0l1w6g1vibn0x11hy7jmdb1kfr86r3zj-xmrig-mo-6.21.0-mo2/bin/libxmrig-cuda.so: cannot open shared object file: No such file or directory)
```

### Steps To Reproduce

1. run xmrig-mo with the Cuda backend enabled (`--cuda`)
2. observe that Cuda is disabled

### Expected behavior
The Cuda backend to be enabled.

### Notify maintainers

@j0hax 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.2355.d032c1a6dfad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325227
