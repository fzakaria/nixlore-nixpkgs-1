From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: digikam
Date: Tue, 15 Apr 2025 14:47:22 +0000
Message-ID: <398882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398882
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Update nixpkgs-unstable-small from d9d5f4b7972df076fe146bf1eb946f6e9df87231' (2025-03-31) ti 41bb44a543ea4c38b2bb5421c42e53437a4f1dc2' (2025-04-15)
3. Build digikam

### Can Hydra reproduce this build failure?

Yes, Hydra reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/294729353

### Relevant log output

```console
error: builder for '/nix/store/q6srfqri59g1lxy74i6x5mds5y3nxfgs-digikam-8.5.0.drv' failed with exit code 1;
       last 25 log lines:
       > [450/3523] Building CXX object core/libs/widgets/CMakeFiles/core_digikamwidgets_obj.dir/text/donlinetranslator_bing.cpp.o
       > In file included from /nix/store/nwyiczjdw4yrw5hdy1a52m29swxq9wg6-ki18n-6.13.0-dev/include/KF6/KI18n/klocalizedstring.h:21,
       >                  from /build/source/core/libs/widgets/text/donlinetranslator_p.h:30,
       >                  from /build/source/core/libs/widgets/text/donlinetranslator_bing.cpp:16:
       > /nix/store/nwyiczjdw4yrw5hdy1a52m29swxq9wg6-ki18n-6.13.0-dev/include/KF6/KI18n/klocalizedcontext.h:43:20: warning: attribute ignored in declaration of 'class KLocalizedContext' [-Wattributes]
       >    43 | class KI18N_EXPORT KLocalizedContext : public QObject
       >       |                    ^~~~~~~~~~~~~~~~~
       > /nix/store/nwyiczjdw4yrw5hdy1a52m29swxq9wg6-ki18n-6.13.0-dev/include/KF6/KI18n/klocalizedcontext.h:43:20: note: attribute for 'class KLocalizedContext' must follow the 'class' keyword
       > [451/3523] Building CXX object core/libs/widgets/CMakeFiles/core_digikamwidgets_obj.dir/text/donlinetranslator_p.cpp.o
       > In file included from /nix/store/nwyiczjdw4yrw5hdy1a52m29swxq9wg6-ki18n-6.13.0-dev/include/KF6/KI18n/klocalizedstring.h:21,
       >                  from /build/source/core/libs/widgets/text/donlinetranslator_p.h:30,
       >                  from /build/source/core/libs/widgets/text/donlinetranslator_p.cpp:16:
       > /nix/store/nwyiczjdw4yrw5hdy1a52m29swxq9wg6-ki18n-6.13.0-dev/include/KF6/KI18n/klocalizedcontext.h:43:20: warning: attribute ignored in declaration of 'class KLocalizedContext' [-Wattributes]
       >    43 | class KI18N_EXPORT KLocalizedContext : public QObject
       >       |                    ^~~~~~~~~~~~~~~~~
       > /nix/store/nwyiczjdw4yrw5hdy1a52m29swxq9wg6-ki18n-6.13.0-dev/include/KF6/KI18n/klocalizedcontext.h:43:20: note: attribute for 'class KLocalizedContext' must follow the 'class' keyword
       > [452/3523] Building CXX object core/libs/widgets/CMakeFiles/core_digikamwidgets_obj.dir/text/donlinetranslator_properties.cpp.o
       > In file included from /nix/store/nwyiczjdw4yrw5hdy1a52m29swxq9wg6-ki18n-6.13.0-dev/include/KF6/KI18n/klocalizedstring.h:21,
       >                  from /build/source/core/libs/widgets/text/donlinetranslator_p.h:30,
       >                  from /build/source/core/libs/widgets/text/donlinetranslator_properties.cpp:16:
       > /nix/store/nwyiczjdw4yrw5hdy1a52m29swxq9wg6-ki18n-6.13.0-dev/include/KF6/KI18n/klocalizedcontext.h:43:20: warning: attribute ignored in declaration of 'class KLocalizedContext' [-Wattributes]
       >    43 | class KI18N_EXPORT KLocalizedContext : public QObject
       >       |                    ^~~~~~~~~~~~~~~~~
       > /nix/store/nwyiczjdw4yrw5hdy1a52m29swxq9wg6-ki18n-6.13.0-dev/include/KF6/KI18n/klocalizedcontext.h:43:20: note: attribute for 'class KLocalizedContext' must follow the 'class' keyword
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/q6srfqri59g1lxy74i6x5mds5y3nxfgs-digikam-8.5.0.drv
error: 1 dependencies of derivation '/nix/store/vh4pabvccnfvsm5jfvi03h4vhkkkbqw4-digikam-8.5.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gkbkn48yhjx2817qvj8fq84nwznbzlh6-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lxms4w3sfh81l0hfylqdwclx88b021kn-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vswx827z9fwz0v6s9fixz6h71dkiv043-hm_fontconfigconf.d10hmfonts.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/llbpad857hnyh3drwpz1dbn2cpb38izz-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2jmyb48jcavb73ldry4xx79qh069v7lf-novaviper-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3p31na7k7yzwkv6i9dpr3g0h38gn74bf-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4y21wnsnb4lnbmqcvh1dmnd6jfry6wyd-hm_.manpath.drv' failed to build
error: 3 dependencies of derivation '/nix/store/jxpcq5y8cak6iwf4y40f36yanl7v3clk-home-manager-files.drv' failed to build
error: 2 dependencies of derivation '/nix/store/wmm2z9dj7jpcnmpv776a6h1zy53abn4c-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cv3r3r1cx9f3yp8bd8jfifw1znxqyrv4-unit-home-manager-novaviper.service.drv' failed to build
```

### Additional context

I have `nixpkgs.cudaSupport` enabled for my flake

### System metadata

❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250406.da98c5d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - nixpkgs: `/nix/store/dda1fgi0jrqh3aj4rhbmmf6svimk5ybc-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/398882
