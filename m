From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenCL doesn't work with Nvidia
Date: Sun, 07 Jul 2024 23:39:16 +0000
Message-ID: <325378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325378
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

OpenCL apps don't work with the Nvidia driver, even though the library files are clearly preset in `/run/opengl-drivers`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Own an Nvidia GPU
2. Try to run an OpenCL app, eg.: `clinfo`
3. Error appears saying that there are no platforms

### Expected behavior

A platform is returned by the driver, and the program works correctly.

### Additional context

I have tried adding `ocl-icd` to `hardware.graphics.extraPackages`, but no luck.

### Notify maintainers

@Kiskae @NickCao 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-beta.1`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```

Note: I am on the LTS kernel, because wlroots compositors and Hyprland don't work on latest+Nvidia for some reason.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325378
