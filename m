From: "sandy081" <sandy081@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/vscode: Disable symbol stripping for VSCode
Date: Sun, 23 Mar 2025 16:55:06 +0000
Message-ID: <392444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392444
X-GitHub-Login: sandy081
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Extension signature verification in VS Code package from NixOS is failing with SIGSYS error code. This is because  the debug symbols are being stripped while packaging VS Code in NixOS. Based on the dotnet issue https://github.com/dotnet/runtime/issues/37334#issuecomment-641061320 , it seems self contained dotnet executables cannot be stripped. For more details refer to this issue - 

https://github.com/microsoft/vscode/issues/223455

### Steps to reproduce

- Install VS Code from NixOS
- Install any extension
🐛 It fails with an error

### Expected behaviour

Installing an extension should succeed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

-

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/392444
