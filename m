From: "caffeinatedgeneral" <caffeinatedgeneral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix_workspace: version 24.11.0.85 is no longer available
Date: Sun, 06 Apr 2025 08:51:31 +0000
Message-ID: <396516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396516
X-GitHub-Login: caffeinatedgeneral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

citrix_workspace requires a nix-prefetch-url linuxx64-24.11.0.85.tar.gz but the required version is no longer available on the citrix site. The latest version is linuxx64-25.03.0.66.tar.gz and the latest previous version is linuxx64-24.5.0.76.tar.gz. 

### Steps to reproduce

add citrix_workspace as a package

### Expected behaviour

citrix workspace requests the prefetching of an available version

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/gb9k87xz4a9c58x7g5jpwqcxidcbl5zl-linuxx64-24.11.0.85.tar.gz.drv' failed with exit code 1;
       last 17 log lines:
       >
       > ***
       > In order to use Citrix Workspace, you need to comply with the Citrix EULA and download
       > the 64-bit binaries, .tar.gz from:
       >
       > https://www.citrix.com/downloads/workspace-app/linux/workspace-app-for-linux-latest.html
       >
       > (if you do not find version 24.11.0.85 there, try at
       > https://www.citrix.com/downloads/workspace-app/)
       >
       > Once you have downloaded the file, please use the following command and re-run the
       > installation:
       >
       > nix-prefetch-url file://$PWD/linuxx64-24.11.0.85.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/gb9k87xz4a9c58x7g5jpwqcxidcbl5zl-linuxx64-24.11.0.85.tar.gz.drv'.
copying path '/nix/store/a37k4q8r2x9kk1rbwr7sdg15h8acshvl-libavif-1.1.1' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/v223hnjrc9qmw42wa252586injdii99d-citrix-workspace-24.11.0.85.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ihnjhjwnhz7pr92s433vk33mpf5favw8-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v44f5pwx9f4jraa5vriz49pmq4xqx4w5-home-manager-generation.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05pre779115.42a1c966be22`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(john): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396516
