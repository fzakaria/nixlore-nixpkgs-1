From: "Saladin1812" <Saladin1812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ols: Illegal hardware instruction (core dumped)
Date: Thu, 16 Jan 2025 20:10:35 +0000
Message-ID: <374371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374371
X-GitHub-Login: Saladin1812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

ols is causing illegal instructions for some reason. However I can confirm ols from vscode.fhs is working fine as it allows vscode to put its own binaries. But using ols from nixpkgs is not working. 

### Steps to reproduce

Install the ols package from nixpkgs unstable 
run `ols --version`

### Expected behaviour

ols (odin language server) should work and behave as expected. 

### Screenshots

![Image](https://github.com/user-attachments/assets/ec44a01e-c2ca-4844-8d83-c5333146bac2)

### Relevant log output

```
zsh: Illegal hardware instruction (core dumped) ols --version
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250114.eb62e6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/xb4yfxa32hsjpincdgjv7xdq9kyys8l9-source`
```

### Notify maintainers

@Astavie @znaniye 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/374371
