From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jamesdsp: failure to build
Date: Wed, 16 Apr 2025 10:58:09 +0000
Message-ID: <399168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399168
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

On NixOS unstable when trying to install jamesdsp normally - I get the build error below.

I'm not sure when this started occurring or what could have caused the breakage though.

### Steps to reproduce

Simply try to install jamesdsp with default options and this build error occurs.

### Expected behaviour

Package should compile successfully

### Screenshots

_No response_

### Relevant log output

```console
       > subprojects/AutoEqIntegration/AeqPackageManager.cpp: In lambda function:
       > subprojects/AutoEqIntegration/AeqPackageManager.cpp:136:54: error: conversion from 'QString' to non-scalar type 'QFile' requested
       >   136 |             QFile versionJson = (databaseDirectory() + "/version.json");
       >       |                                 ~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
       > subprojects/AutoEqIntegration/AeqPackageManager.cpp: In lambda function:
       > subprojects/AutoEqIntegration/AeqPackageManager.cpp:162:52: error: conversion from 'QString' to non-scalar type 'QFile' requested
       >   162 |             QFile indexJson = (databaseDirectory() + "/index.json");
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11-hardened1, NixOS, 24.11 (Vicuna), 24.11.20250404.749bd56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/3vv7lymn14vh6kpxwzy0k10hh6vmy2dv-source`
 ```

### Notify maintainers

@pasqui23 @wineee 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399168
