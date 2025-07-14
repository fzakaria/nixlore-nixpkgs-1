From: "minhnbnt" <minhnbnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: btop: can't monitor Intel GPU usage
Date: Mon, 14 Jul 2025 04:04:02 +0000
Message-ID: <424986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424986
X-GitHub-Login: minhnbnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`btop` requires additional capabilities to monitor Intel GPU. See [this comment](https://github.com/aristocratos/btop/pull/903#issuecomment-2480255033).

### Steps to reproduce

Install `btop` from `nixpkgs`.
Run `btop` as a **normal user**.

### Expected behaviour

Btop will also show the GPU graph.

### Screenshots

### `btop` from `nixpkgs`
https://github.com/user-attachments/assets/bd6f3e5a-f68c-4a69-9cd5-e328dd85e61c

### `btop` with `setcap cap_perfmon=+ep`
https://github.com/user-attachments/assets/94319b6d-eef2-4fe5-8564-81383eec9e15

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`
```
### Notify maintainers

@khaneliman @rmcgibbo @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424986
