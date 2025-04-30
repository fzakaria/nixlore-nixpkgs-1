From: "mipmip" <mipmip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hedgedoc-cli: run without arguments gives uninformative error
Date: Wed, 30 Apr 2025 09:24:08 +0000
Message-ID: <403003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403003
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I run `nix run nixpkgs#hedgedoc-cli` this error message follows:
```
/nix/store/bx4867rnkyz9m230gqjcqs7ml465kfjz-hedgedoc-cli-1.0/bin/.codimd-wrapped: line 374: $1: unbound variable
```

The upstream version gives the default help text as output.

### Steps to reproduce

nix run nixpkgs#hedgedoc-cli

### Expected behaviour

display default help message: nix run nixpkgs#hedgedoc-cli help

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.13.6, NixOS, 24.11 (Vicuna), 24.11.20250310.ebe2788`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.12`
- nixpkgs: `/nix/store/d1n5ak0xa4d17jld7cpg96a353hiyyvz-source`


### Notify maintainers

@drupol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403003
