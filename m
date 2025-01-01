From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: firebase-tools
Date: Wed, 01 Jan 2025 00:26:07 +0000
Message-ID: <369813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369813
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-build -A firebase-tools` on x86_64-Linux or aarch64-darwin
2. Observe: `make` fails while building `re2`

Note: This failure is also [visible in Hydra](https://hydra.nixos.org/build/282541543)

## Build log

See https://hydra.nixos.org/build/282541543 (it matches the failure on both of my machines)

## Additional context

Recently auto-updated via #366082 

From `hydra-check`

```sh
✖ (Failed)             firebase-tools-13.29.1  2024-12-24  https://hydra.nixos.org/build/282541543
⏹ (Cancelled)          firebase-tools-13.29.1  2024-12-22  https://hydra.nixos.org/build/282459165
✖ (Dependency failed)  firebase-tools-13.28.0  2024-12-18  https://hydra.nixos.org/build/282297112
⏹ (Cancelled)          firebase-tools-13.28.0  2024-12-16  https://hydra.nixos.org/build/282190407
✖ (Dependency failed)  firebase-tools-13.28.0  2024-12-10  https://hydra.nixos.org/build/281570149
✔                      firebase-tools-13.20.2  2024-12-03  https://hydra.nixos.org/build/280779494
```


## Metadata

```sh
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/g9bw874w67bfsvg93szwnxxjxp4lphby-source`
```

and also

```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 25.05 (Warbler), 25.05.20241227.634fd46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-23.05"`
 - channels(sec): `""`
 - nixpkgs: `/nix/store/zgzjib5vbxl9l2ridhjfvs1ll6lil8s6-source`
```

## Notify maintainers

@momeemt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369813
