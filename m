From: "tbrtje" <tbrtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apacheHttpdPackages.mod_auth_mellon: undefined symbol: xmlSecCryptoAppKeyLoad
Date: Thu, 13 Feb 2025 21:52:45 +0000
Message-ID: <381870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381870
X-GitHub-Login: tbrtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When loading mod_auth_mellon httpd fails to start, because it does not properly load the required libraries.
The following error occurs:
httpd: Syntax error on line 68 of /etc/httpd/httpd.conf: Cannot load /nix/store/0rzin7zjbkzdwxy0sxh63bxkyw65pjmc-mod_auth_mellon-0.19.1/modules/mod_auth_mellon.so into server: /nix/store/c1hdpwdzhprm1qm666bd7hj6klkcn6r0-lasso-2.8.2/lib/liblasso.so.3: undefined symbol: xmlSecCryptoAppKeyLoad

### Steps to reproduce

Try to start HTTPd with the described module

### Expected behaviour

the module should load correctly and httpd should start

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-4-pve, NixOS, 24.11 (Vicuna), 24.11.20250208.a45fa36`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05.6668.e8c38b73aeb2"`
 - nixpkgs: `/nix/store/npygzssnfk3hnk30aw9lyw1zmnndc9bk-source`

### Notify maintainers

@womfoo 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381870
