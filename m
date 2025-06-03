From: "sly74fr" <sly74fr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireshark: wireshark binary missing on Darwin
Date: Tue, 03 Jun 2025 09:30:21 +0000
Message-ID: <413540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413540
X-GitHub-Login: sly74fr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (24.11)

### Describe the bug

While trying "nix-shell -p wireshark” on my Darwin machine (Version 22.6.0), it seems that the “wireshark” binary is not in the output in /nix/store/3v8qnxq2ylz7i4khxlr9nc8b6zs7wglb-wireshark-qt-4.4.6/bin


### Steps to reproduce

nix-shell -p wireshark

### Expected behaviour

wireshark binary is not in the output in /nix/store/3v8qnxq2ylz7i4khxlr9nc8b6zs7wglb-wireshark-qt-4.4.6/bin

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m" 
warning: error: unable to download 'https://channels.nixos.org/flake-registry.json': SSL connect error (35) TLS connect error: error:1100009E:X509 V3 routines::invalid certificate; retrying in 337 ms
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
warning: error: unable to download 'https://cache.nixos.org/nix-cache-info': SSL connect error (35) TLS connect error: error:1100009E:X509 V3 routines::invalid certificate; retrying in 255 ms
these 2 paths will be fetched (0.01 MiB download, 0.04 MiB unpacked):
  /nix/store/fl5mdd9rk34hfn9yvp9jhjgmsr8ym75m-DarwinTools-1
  /nix/store/qmgflk047ik863b0kkdbz0km0i47znc7-nix-info
copying path '/nix/store/fl5mdd9rk34hfn9yvp9jhjgmsr8ym75m-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/qmgflk047ik863b0kkdbz0km0i47znc7-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.7.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.6.0) 2.29.0`
 - nixpkgs: `/nix/store/dzwwydggypqg4p8r6if5zdaqyzhsxjkd-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413540
