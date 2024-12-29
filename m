From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scorched3d
Date: Sun, 29 Dec 2024 21:19:29 +0000
Message-ID: <369237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369237
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install scorched3d via whichever mechanism.

## Build log

```
error: builder for '/nix/store/2k8d8qfnxjpj2g9bw13b7ny8i2l5v4n2-scorched3d-44.drv' failed with exit code 1;
       last 25 log lines:
       > checking for gcc option to accept ISO C89... none needed
       > checking for style of include used by make... GNU
       > checking dependency style of gcc... none
       > checking whether we are using the GNU C++ compiler... yes
       > checking whether g++ accepts -g... yes
       > checking dependency style of g++... none
       > checking for ranlib... ranlib
       > checking for beer in -lfridge... no
       > Warning: No beer found in fridge!
       > We highly suggest that you rectify this situation immediately.
       > checking for OpenGL support... yes
       > checking for GLEW support... yes
       > checking for OpenAL support... checking for openal-config... no
       > The openal-config script installed by OpenAL could not be found
       > Make sure openal-config is in your path, or set the OPENAL_CONFIG
       > environment variable to the full path to openal-config.
       > Trying pkg-config instead.
       > checking for pkg-config... /nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2/bin/pkg-config
       > yes
       > checking for Freealut support... checking for freealut-config... /nix/store/fg4lg3c3bjkf6gklcg2amclkgp2q1d5i-freealut-1.1.0/bin/freealut-config
       > yes
       > checking for OpenAL compilation... *** Compiled but failed to link using the OpenAL library.
       > *** LIBS = -L/nix/store/df1196q8yx7xgwh5pkq6v477r1diykx1-openal-soft-1.23.1/lib -lopenal -L/nix/store/fg4lg3c3bjkf6gklcg2amclkgp2q1d5i-freealut-1.1.0/lib -lalut
       > *** Check the OpenAL library is on the LD_LIBRARY_PATH
       > configure: error: *** Check the OpenAL library is correctly installed.
       For full logs, run 'nix log /nix/store/2k8d8qfnxjpj2g9bw13b7ny8i2l5v4n2-scorched3d-44.drv'.
```

Full build failure log at https://gist.github.com/nipsy/94c69b441bacdd72534889b2c7c6fb4c.

## Metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```

## Notify maintainers

@abbradar 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369237
