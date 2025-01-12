From: "mgdbbrt" <mgdbbrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: niri: mesa error
Date: Sun, 12 Jan 2025 20:13:17 +0000
Message-ID: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273
X-GitHub-Login: mgdbbrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I use niri on Ubuntu (24.04) via nixpkgs (bffc22eb) with nixGL (310f8e49) , but now the screen goes blank when executing niri from the TTY and I get the following error: MESA-LOADER: failed to open dri: /run/opengl-driver/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm, suffix _gbm)

## Steps to reproduce

Steps to reproduce the behavior:

1. Execute `niri` from a TTY.

## Additional context

The error does not occur with nixpkgs d3c42f18.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`

## Notify maintainers

@iogamaster
@foo-dogsquared
@sodiboo
@getchoo

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373273
