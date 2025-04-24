From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.snowflake-sqlalchemy
Date: Thu, 24 Apr 2025 16:22:00 +0000
Message-ID: <401489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401489
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

The package has been marked as broken because of dependency on [`SQLAlchemy<2`](https://github.com/snowflakedb/snowflake-sqlalchemy/issues/380), but that has since been fixed, and SQLAlchemy 2.x versions are now supported.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Package ‘python3.12-snowflake-sqlalchemy-1.7.3’ in /nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix:36 is marked as broken, refusing to evaluate.
```
### Additional context

The package now uses [hatchling](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/hatchling/default.nix) to build the package. Besides removing the `broken` flag, there might be more changes needed

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401489
