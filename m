From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fmsynth
Date: Tue, 14 Jan 2025 19:49:46 +0000
Message-ID: <373829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373829
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Select fmsynth for installation via whichever method.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/284993013

### Relevant log output

```console
error: builder for '/nix/store/1avfhgbb214gvzslgsvydf1q9bckc8ym-fmsynth-unstable-2015-02-07.drv' failed with exit code 2;
       last 25 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > substituteStream() in derivation fmsynth-unstable-2015-02-07: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'GNUmakefile')
       > Package lvtk-gtkui-1 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `lvtk-gtkui-1.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'lvtk-gtkui-1' found
       > Package lvtk-gtkui-1 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `lvtk-gtkui-1.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'lvtk-gtkui-1' found
       > Package lvtk-plugin-1 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `lvtk-plugin-1.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'lvtk-plugin-1' found
       > Package lvtk-plugin-1 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `lvtk-plugin-1.pc'
       > to the PKG_CONFIG_PATH environment variable
       > No package 'lvtk-plugin-1' found
       > ttl2c fmsynth.ttl fmsynth.peg
       > make: ttl2c: No such file or directory
       > make: *** [GNUmakefile:46: fmsynth.peg] Error 127
       For full logs, run 'nix log /nix/store/1avfhgbb214gvzslgsvydf1q9bckc8ym-fmsynth-unstable-2015-02-07.drv'.
```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250113.9abb87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7hw19rbs6p20l2gxbf13la04pcs2znmz-source`
```

### Notify maintainers

@magnetophon 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/373829
