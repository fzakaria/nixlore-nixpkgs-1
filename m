From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.mdtraj
Date: Mon, 19 Aug 2024 21:17:58 +0000
Message-ID: <335922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335922
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

``` shell
nix build --impure --expr 'let nixpkgs = builtins.getFlake "github:nixos/nixpkgs/nixpkgs-unstable"; pkgs = nixpkgs.legacyPackages.x86_64-linux; in pkgs.python3Packages.mdtraj'
```

### Build log

```
Running phase: patchPhase
applying patch /nix/store/45xz4hyhik3f56j2hzg05dvm3kafnjws-gsd_3-compatibility.patch
patching file devtools/conda-envs/test.yaml
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file devtools/conda-envs/test.yaml.rej
patching file mdtraj/formats/gsd.py
Hunk #1 FAILED at 32.
Hunk #2 FAILED at 41.
Hunk #3 FAILED at 57.
Hunk #4 FAILED at 85.
Hunk #5 FAILED at 99.
Hunk #6 FAILED at 119.
Hunk #7 FAILED at 134.
Hunk #8 FAILED at 147.
Hunk #9 FAILED at 155.
Hunk #10 FAILED at 167.
Hunk #11 FAILED at 177.
Hunk #12 FAILED at 185.
Hunk #13 FAILED at 208.
Hunk #14 FAILED at 231.
Hunk #15 FAILED at 263.
Hunk #16 FAILED at 283.
16 out of 16 hunks FAILED -- saving rejects to file mdtraj/formats/gsd.py.rej
```

### Notify maintainers

@natsukium

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.05 (Uakari), 24.05.20240815.c3d4ac7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7sprarsdfz9qcd7859phvr9nvhi14mri-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335922
