From: "xdinterface" <xdinterface@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: angular-language-server: collision with typescript
Date: Wed, 05 Mar 2025 20:57:36 +0000
Message-ID: <387400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387400
X-GitHub-Login: xdinterface
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I am trying to add the angular-language-server to my packages but it collides with my typescript package.

### Steps to reproduce

Add typescript and angular-language-server to your packages and use nixos-rebuild switch to rebuild the system.

### Expected behaviour

Both packages should be able to be installed alongside each other.

### Screenshots

_No response_

### Relevant log output
```console
error: builder for '/nix/store/qkbvpaz7r4738h46l2nm6lw4jwfmi439-home-manager-path.drv' failed with exit code 2;
       last 2 log lines:
       > warning: different permissions in `/nix/store/gz2hn0l6dz4qbvjdliz5517aan87732x-typescript-5.6.3/lib/node_modules/typescript/ThirdPartyNoticeText.txt' and `/nix/store/16ia3wrrhknxckkh1g9h4y7x4dvg28xj-angular-language-server-19.1.0/lib/node_modules/typescript/ThirdPartyNoticeText.txt': 0444 <-> 0555 at /nix/store/g1yy0f7gq66w9bd5nd9jr2g3jsff9nil-builder.pl line 103.
       > error: collision between `/nix/store/16ia3wrrhknxckkh1g9h4y7x4dvg28xj-angular-language-server-19.1.0/lib/node_modules/typescript/ThirdPartyNoticeText.txt' and `/nix/store/gz2hn0l6dz4qbvjdliz5517aan87732x-typescript-5.6.3/lib/node_modules/typescript/ThirdPartyNoticeText.txt'
       For full logs, run 'nix log /nix/store/qkbvpaz7r4738h46l2nm6lw4jwfmi439-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/yyzflxb3iqp33d72r2z9jkfmkbyai77l-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3zrr2zagxfbwipqp0r50xymfp29byr5i-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j0k8qgv8dr9q1fsv0l2hgp65q1da4jf1-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2lgcygfp1g9c3hnr9ymf52c9qddr37f9-nixos-system-framework-24.11.20250302.1546c45.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 24.11 (Vicuna), 24.11.20250302.1546c45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/070ny7v4l1lbwx44ac3bsagzwx9mjdcy-source`

### Notify maintainers

@tricktron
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387400
