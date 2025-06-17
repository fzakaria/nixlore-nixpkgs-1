From: "EliRibble" <EliRibble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/onlyoffice-documentserver: unable to configure wopi
Date: Tue, 17 Jun 2025 15:51:13 +0000
Message-ID: <417587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417587
X-GitHub-Login: EliRibble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Onlyoffice DocumentServer has the ability to enable a feature called "Web Application Open Platform Interface Protocol (WOPI)". See [their documentation](https://api.onlyoffice.com/docs/docs-api/using-wopi/overview/). This configuration option is not exposed via the NixOS module configuration and should be.

### Steps to reproduce

None - it's just an option that isn't exposed and is always disabled.

### Expected behaviour

It should be available to enable

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.89, NixOS, 25.05 (Warbler), 25.05.20250615.6c64dab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos-25.05"`
 - nixpkgs: `/nix/store/2dxcfxs68pbrvhr2ygh1clwnwg692k1f-source`

### Notify maintainers

@SuperSandro2000 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417587
