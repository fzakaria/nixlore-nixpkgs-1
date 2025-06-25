From: "rehmano" <rehmano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bolt-launcher: RS3 crashes on loading window
Date: Wed, 25 Jun 2025 21:43:56 +0000
Message-ID: <420049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420049
X-GitHub-Login: rehmano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

RS3 recently started crashing on the `loading application resources` stage for the initial startup window. Issue for `bolt-launcher` [here](https://github.com/Adamcake/Bolt/issues/137). 

Creating this issue for Nixpkgs as only Nix users have reported the issue.

I did attempt updating the package to 0.17.0 myself and that did not seem to resolve the issue.

### Steps to reproduce

- Start RS3.
- Wait for `loading application resources`.
- Crash.

### Expected behaviour

RS3 starting up and loading as expected.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`

Flake based configuration, config available [here](https://github.com/rehmano/nixos-config).

### Notify maintainers

@nezia1 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420049
