From: "Naitrate" <Naitrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unityhub: Vulkan unavailable in projects regardless of forcing it with launch parameters or adjusting project settings
Date: Sun, 02 Mar 2025 02:30:17 +0000
Message-ID: <386291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386291
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When I use the Unity Editor (through Unity Hub) through the NixOS package, it is stuck on OpenGL 4.5 (Via OpenGL Core, which Unity plans on phasing out support for soon).

### Steps to reproduce

Try a project with the Nix package for unityhub using the latest editor version, and then try it with the Flatpak version that is available on Flathub.

Afterwards, try exporting a Linux build of the project, and then run it with "MANGOHUD=1". You should notice that it uses Vulkan unlike the editor being ran from unityhub.

### Expected behaviour

If Vulkan works on the system, it should detect that without an issue

### Screenshots

![Image](https://github.com/user-attachments/assets/a3903cea-9fe5-48c6-8283-3cc681805828)
![Image](https://github.com/user-attachments/assets/1fc233e8-2f67-468b-8c57-456248f8142a)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.20250226.5135c59`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/vdyq3cl640n39sclkc8br4xgd09fdj2w-source`

### Notify maintainers

@tesq0 
@huantianad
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
GitHub: https://github.com/NixOS/nixpkgs/issues/386291
