From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yaak: launches to blank window on AMD hardware
Date: Sat, 22 Mar 2025 10:52:28 +0000
Message-ID: <392063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392063
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Upon launching Yaak, the window is grey and there is an error shown in the terminal:
```
Could not create default EGL display: EGL_BAD_PARAMETER. Aborting...
```

### Steps to reproduce

- Install Yaak from Nixpkgs unstable (as it is not in stable yet)
- Launch the program in a terminal by running `yaak`
- Observe the grey window and program launch hanging on the aforementioned error message

### Expected behaviour

The program should launch fully and not hang on a grey window

### Screenshots

![Image](https://github.com/user-attachments/assets/ef711603-d418-4aac-a87a-573c43fc35a6)

### Relevant log output

```console
[2025-03-22][10:47:10][INFO][tauri_app_lib::window] Create new window label=main_0
[2025-03-22][10:47:10][INFO][tauri_app_lib::updates] Checking for updates mode=stable
Could not create default EGL display: EGL_BAD_PARAMETER. Aborting...
```

### Additional context

This issue has also been discussed in the package request issue: #341185

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.82, NixOS, 24.11 (Vicuna), 24.11.20250320.7105ae3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/qjmsdak7fhqc7pi922i2mgm45f7af9h8-source`

### Notify maintainers

@redyf 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/392063
