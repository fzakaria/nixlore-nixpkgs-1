From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lightspark
Date: Thu, 13 Feb 2025 06:25:15 +0000
Message-ID: <381656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381656
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. `nix build nixpkgs#lightspark`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288047537

### Relevant log output

```console
error: builder for '/nix/store/0hdy5q7ggw5cv8r9hwp30136mvdp74g9-lightspark-0.8.7.drv' failed with exit code 1;
       last 25 log lines:
       > -- Checking for module 'libcurl'
       > --   Found libcurl, version 8.11.1
       > -- Checking for module 'librtmp'
       > --   Found librtmp, version v2.4
       > -- Looking for C++ include atomic
       > -- Looking for C++ include atomic - found
       > -- Checking for module 'x11'
       > --   Found x11, version 1.8.10
       > Package xdmcp was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `xdmcp.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'xdmcp', required by 'xcb', not found
       > Package xdmcp was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `xdmcp.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'xdmcp', required by 'xcb', not found
       > Package xdmcp was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `xdmcp.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'xdmcp', required by 'xcb', not found
       > Package xdmcp was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `xdmcp.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'xdmcp', required by 'xcb', not found
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/0hdy5q7ggw5cv8r9hwp30136mvdp74g9-lightspark-0.8.7.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 25.05 (Warbler), 25.05.20250204.a1e849f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - channels(john): `""`
 - nixpkgs: `/nix/store/j0kja4rrv8xwwvprbza8vrj4wy31667f-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/381656
