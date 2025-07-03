From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ndi-6
Date: Thu, 03 Jul 2025 14:42:25 +0000
Message-ID: <422108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422108
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to install either ndi-6 or obs-studio-plugin.distroav (which depends on ndi-6) from nixpkgs-unstable.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/9rvz8kx61fkgahkiww4x873sxzhj7sh0-Install_NDI_SDK_v6_Linux.tar.gz.drv':
         specified: sha256-6iqjexwILth2muLpXWQjDVTvOuMq4jM8KBYnpPmViU8=
            got:    sha256-10pxvHLYbQ1p3NKSTC1I3YAFkPbYSCenXTEWukqy5TY=
error: 1 dependencies of derivation '/nix/store/nd3l82iirzap6arhppdm1v7ijx4vqf4l-ndi-6-6.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xxp34hsx2bgm23hk9nbgaihwm31fp7v0-distroav-6.0.0.drv' failed to build
```

### Additional context

The Hydra status I added is wrong as everytime I try to run a search on https://hydra.nixos.org/search I'm getting an error 500. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250622.c7ab752`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/m9ixqfn070r888862v5q94fhjrqppxrf-source`

### Notify maintainers


@globule655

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422108
