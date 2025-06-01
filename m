From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `zed-editor-fhs`: mismatch with `zed-editor` about provided packages and outputs
Date: Sun, 01 Jun 2025 11:42:11 +0000
Message-ID: <412912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412912
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

`zed-editor-fhs` seems to have mismatching provided packages and output compared to `zed-editor`

### Steps to reproduce

Checkout both provided packages and output in https://search.nixos.org/packages?channel=unstable&type=packages&query=zed-editor

### Expected behaviour

A matching provided packages and output between `zed-editor-fhs` and `zed-editor`

### Screenshots

- [![nixpkgs - "zed-editor"](https://github.com/user-attachments/assets/9af0e6d1-7ce3-443a-a8a9-35c79d65addc)](https://search.nixos.org/packages?channel=unstable&type=packages&query=zed-editor)

- [![`zed-editor`](https://github.com/user-attachments/assets/9702a010-b422-4969-8f96-aa9bcaaf093b)](https://search.nixos.org/packages?channel=unstable&type=packages&query=zed-editor)

- [![`zed-editor-fhs`](https://github.com/user-attachments/assets/51aacf16-2641-4f9d-ba00-7e4881ca77bf)](https://search.nixos.org/packages?channel=unstable&type=packages&query=zed-editor)

### Relevant log output

```console

```

### Additional context

https://github.com/NixOS/nixpkgs/tree/nixos-25.05/pkgs/by-name/ze/zed-editor

### System metadata

N/A

### Notify maintainers

@GaetanLepage @niklaskorz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412912
