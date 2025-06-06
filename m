From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: obs-studio-plugins.obs-nvfbc
Date: Fri, 06 Jun 2025 03:38:20 +0000
Message-ID: <414414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414414
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

`pkgs.obs-studio-plugins.obs-nvfbc` fails to build when inputted in the nix configuration file.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
copying dependency: /nix/store/1bsxxdrk4604ham71jfhfp2gf6sqbc2p-linux-6.14.10-modules/lib/modules/6.14.10/kernel/drivers/ata/sata_sis.ko.xz
error: builder for '/nix/store/qhhi8ajinvcbs8vfra6i41qjz6783lsg-obs-nvfbc-0.0.7.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/4jrnm1ccfxsy6fari9gzy2aynfriw95w-wrapped-obs-studio-31.0.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/43c1zpdjx25491y8g61d92g5pwip7kzp-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cd819kara57mpjmxfj8y5hrc3x9b5n16-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nsy82bl3v06rmzz45zbv6096dbydqk7r-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b45v5n515spkl7sgs3gnzqn15wfzbw97-nixos-system-nixos-25.05.803471.4792576cb003.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9, NixOS, 25.05 (Warbler), 25.05.803297.10d7f8d34e5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/wgarwr2y1718k6vn82jw5jnh98h895j6-nixos-25.05/nixos`


### Notify maintainers

@babbaj 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414414
