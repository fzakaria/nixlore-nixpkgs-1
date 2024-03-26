From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: steampipe
Date: Tue, 26 Mar 2024 08:50:39 +0000
Message-ID: <299117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299117
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *steampipe*

### Build log
```
these 2 derivations will be built:
  /nix/store/wyf4h6qdm515kyldlbrj16zbnza3y6dp-steampipe-0.22.1-go-modules.drv
  /nix/store/0r0km7qdb51czbb3yc25f117rlycwgx1-steampipe-0.22.1.drv
building '/nix/store/wyf4h6qdm515kyldlbrj16zbnza3y6dp-steampipe-0.22.1-go-modules.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/7qrxkf1djvza1bf5d4nacn9xbv4s2wcx-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/wyf4h6qdm515kyldlbrj16zbnza3y6dp-steampipe-0.22.1-go-modules.drv':
         specified: sha256-jC77z/1EerJSMK75np9R5kX+cLzTh55cFFlliAXASEw=
            got:    sha256-U0BeGCRLjL56ZmVKcKqrrPTCXpShJzJq5/wnXDKax6g=
error: 1 dependencies of derivation '/nix/store/0r0km7qdb51czbb3yc25f117rlycwgx1-steampipe-0.22.1.drv' failed to build
```
### Additional context

Occurred after a `nixflake update` and a `home-manager switch`.

### Notify maintainers

@hardselius @wegank

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.20240322.56528ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11, nixpkgs-23.11"`
 - nixpkgs: `/home/aroussel/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299117
