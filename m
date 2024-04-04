From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The "modern" `meta.platforms` patterns are undocumented
Date: Thu, 04 Apr 2024 00:33:45 +0000
Message-ID: <301393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301393
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The documentation of [`lib.meta.platformMatch`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.meta.platformMatch) mentioned three kinds of patterns of `meta.platform`, but the the [documentation](https://nixos.org/manual/nixpkgs/unstable/#var-meta-platforms) about the `platforms` attribute in *Nixpkgs Manual* section *Standard meta-attributes only covers the first one.

### Steps to reproduce
1. Visit https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.meta.platformMatch to see the `lib.meta.platformMatch` documentation.
2. Visit https://nixos.org/manual/nixpkgs/unstable/#var-meta-platforms and see the lack of standard meta-attributes documentation about `meta.platforms`.
3. Compare the first two parts of Nixpkgs Manual.
4. See the missing documentation.

## Notify maintainers
@Ericson2314 author of #37395 that introduces `lib.meta.platformMatch` and mentioned the second kind of patterns in its documentation.
Adam Joseph <adam@westernsemico.com> author of #192197 and #212939, the latter introduces the third kind of patterns.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 23.11 (Tapir), 23.11.20231212.cf28ee2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/ch82i0ka6gw80amas17rfy392yyidpsf-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301393
