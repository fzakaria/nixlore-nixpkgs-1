From: "phucisstupid" <phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghostty: marked as broken on Darwin/macOS
Date: Tue, 11 Mar 2025 14:25:57 +0000
Message-ID: <388984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388984
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

# Ghostty package is marked as broken on Darwin/macOS

## Description
The package `ghostty-1.1.2` is currently marked as broken in `nixpkgs`, causing the following error when attempting to install it on macOS:

```
error: Package ‘ghostty-1.1.2’ is marked as broken, refusing to evaluate.
```

This prevents users from installing `ghostty` on Darwin-based systems.


2. Observe the error message about the package being marked as broken.

## System Information
- **OS:** macOS (Darwin)

## Additional Context
If `ghostty` is permanently broken on macOS, it would be helpful to document why and suggest alternatives. Otherwise, fixing the package would be appreciated.

Thanks for looking into this! 🚀

### Steps to reproduce

## Steps to Reproduce
1. Run the following command on macOS:
   ```sh
   nix-env -iA nixpkgs.ghostty
   ```

### Expected behaviour

`ghostty` should either: - Be available for installation on Darwin if it's still supported. - Have an explanation for why it is broken, along with possible alternatives.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/3l0ac70bvhxiybc6khi1pmcw91392l4s-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/388984
