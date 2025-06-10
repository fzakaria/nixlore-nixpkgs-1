From: "Xaver106" <Xaver106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prusa-slicer: Blank plater view with OpenGL error 1286
Date: Tue, 10 Jun 2025 21:59:46 +0000
Message-ID: <415703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415703
X-GitHub-Login: Xaver106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Upstream issue report: https://github.com/prusa3d/PrusaSlicer/issues/14527
I don't know if the root cause is the same, but the issue is identical.

Context: I have an NVIDIA GPU and run KDE with wayland.

On starting prusa-slicer the plater view is blank. It seems I can still interact with it, as I can open the import screen. When starting with `prusa-slicer --opengl-debug` the console gets spammed with:
```console
OpenGL DEBUG message [Error/API/high]:
(1286): GL_INVALID_FRAMEBUFFER_OPERATION error generated. Operation is not valid because a bound framebuffer is not framebuffer complete. 
```
I tried NVIDIA's stable/production/beta drivers, no changes.

### Steps to reproduce

Starting Prusa Slicer alone or as a file.

### Expected behaviour

The plater view should show the plater.

### Screenshots

![Image](https://github.com/user-attachments/assets/dc8c9be3-b93d-461c-b04f-cad3be39456c)

### Relevant log output

```console
OpenGL DEBUG message [Error/API/high]:
(1286): GL_INVALID_FRAMEBUFFER_OPERATION error generated. Operation is not valid because a bound framebuffer is not framebuffer complete.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`



### Notify maintainers

@thorstenweber83 @hesiod @FliegendeWurst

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415703
