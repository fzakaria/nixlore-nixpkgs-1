From: "johanbrandhorst" <johanbrandhorst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg: enable svt-av1 on aarch64
Date: Mon, 12 May 2025 21:26:58 +0000
Message-ID: <406578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406578
X-GitHub-Login: johanbrandhorst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When the ffmpeg package was created, svt-av1 did not support building for aarch64 (ARM). However, support was [added in December of 2023](https://gitlab.com/AOMediaCodec/SVT-AV1/-/merge_requests/2135), but the current `ffmpeg` package builds are still skipping svt-av1 when the host platform is aarch64. I believe we should be able to remove this constraint.

### Steps to reproduce

Just inspect the package code: https://github.com/NixOS/nixpkgs/blob/d89fc19e405cb2d55ce7cc114356846a0ee5e956/pkgs/development/libraries/ffmpeg/generic.nix#L136.

### Expected behaviour

Enable using svt-av1 on Arm

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

This is irrelevant

### Notify maintainers

@Atemu @jopejoe1 @emilazy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406578
