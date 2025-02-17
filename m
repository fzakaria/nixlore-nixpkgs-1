From: "TYTheBeast" <TYTheBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freecad-wayland: The FEM module is built without NETGEN support. Meshing will not work!!!
Date: Mon, 17 Feb 2025 14:54:03 +0000
Message-ID: <382847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382847
X-GitHub-Login: TYTheBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Attempting to use the NETGEN FEM mesh generator will result in the following error:
`The FEM module is built without NETGEN support. Meshing will not work!!!`

I believe this to be a disabled build flag, as mentioned [here](https://github.com/FreeCAD/FreeCAD/issues/18145#issuecomment-2501678973).

### Steps to reproduce

1. Install the package `freecad-wayland`
2. For ease of testing, refer to [this tutorial](https://www.youtube.com/watch?v=YJd78HWdK1M) on how to use the FEM workbench. Disclaimer: I am not sharing the tutorial with the intention to promote the YouTube channel which has released the tutorial, but simply for ease of testing and use amongst less experienced FreeCAD users, me included.
3. After following through with the tutorial up to [this timestamp](https://youtu.be/YJd78HWdK1M?si=E3ZRsd2zU1e9_K-Z&t=326) the error will show up.

### Expected behaviour

I expected NETGEN to work out of the box, as it is supposed to be a feature built into FreeCAD.

### Screenshots

![Image](https://github.com/user-attachments/assets/4c2f3769-039d-4614-9fe1-47c41ecd4c90)
![Image](https://github.com/user-attachments/assets/d6fdcb66-82cb-4582-89a5-1794f451025b)

### Relevant log output

```console

```

### Additional context

I believe [this issue](https://github.com/FreeCAD/FreeCAD/issues/18145) to be more informative than I ever could be.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 24.11 (Vicuna), 24.11.20250213.0b73e36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@gebner @srounce 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/382847
