From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.idea-community: Code With Me plugin is missing
Date: Fri, 04 Jul 2025 21:48:02 +0000
Message-ID: <422534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422534
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The Code With Me plugin is not installed by default.

### Steps to reproduce

Install and open jetbrains.idea-community, the Code With Me plugin should not appear in the plugins list.

### Expected behaviour

I would expect the plugin to already be installed because it should be bundled with the IDE.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`
```

### Notify maintainers

@edwtjo @gytis-ivaskevicius @steinybot @AnatolyPopov @tymscar @edwtjo @leona-ya @theCapypara @thiagokokada @jamesward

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422534
