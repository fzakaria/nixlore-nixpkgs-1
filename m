From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: manifold
Date: Wed, 18 Jun 2025 03:46:36 +0000
Message-ID: <417728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417728
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

include manifold or openscad-unstable package and rebuild system.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300266695

### Relevant log output

```console
error: builder for '/nix/store/qsqz50am3qnrhk7yfzyc46zhsm2g4lqh-manifold-3.1.1.drv' failed with exit code 1;
       last 25 log lines:
       > [       OK ] Polygon.SpongeMore (0 ms)
       > [ RUN      ] Polygon.Sponge3b
       > [       OK ] Polygon.Sponge3b (0 ms)
       > [ RUN      ] Polygon.Sponge3a
       > [       OK ] Polygon.Sponge3a (1 ms)
       > [ RUN      ] Polygon.BigSponge
       > [       OK ] Polygon.BigSponge (18 ms)
       > [ RUN      ] Polygon.Zebra1
       > [       OK ] Polygon.Zebra1 (2 ms)
       > [ RUN      ] Polygon.Zebra
       > [       OK ] Polygon.Zebra (914 ms)
       > [ RUN      ] Polygon.Zebra3
       > [       OK ] Polygon.Zebra3 (973 ms)
       > [----------] 108 tests from Polygon (1917 ms total)
       >
       > [----------] Global test environment tear-down
       > [==========] 285 tests from 11 test suites ran. (37632 ms total)
       > [  PASSED  ] 284 tests.
       > [  FAILED  ] 1 test, listed below:
       > [  FAILED  ] CrossSection.RoundOffset
       >
       >  1 FAILED TEST
       >   YOU HAVE 1 DISABLED TEST
       >
       >
       For full logs, run:
         nix log /nix/store/qsqz50am3qnrhk7yfzyc46zhsm2g4lqh-manifold-3.1.1.drv
error: 1 dependencies of derivation '/nix/store/bv12zrr17zmzw18qdsbm2bvi4lvihrx2-openscad-unstable-2025-06-04.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ql6n16sx1h9xdhz09391i094lykrslpn-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fvbhzimzc11d2q5zcv2f64m27n9ra9vq-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ln9ail7k6yd8p7m5zissv949z2q8fxc7-openscad-unstable-2025-06-04-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4s7ycn99q2qy6qil5xxyml3zwmll42f7-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w7lpg7z6rkqdpf2h8pajgsmilkic2nw0-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pmj2pg0y8jr1zg112kjzls95if53f2pm-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b90rf4j8baaa4jq557yn8snawb7hx999-nixos-system-eddie-25.11.20250617.9e83b64.drv' failed to build
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`

### Notify maintainers

@hzeller @pca006132 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417728
