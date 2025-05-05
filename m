From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: softmaker-office-nx (and maybe softmaker-office): system cursor theme not applied on plasma 6
Date: Mon, 05 May 2025 12:57:22 +0000
Message-ID: <404363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404363
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I am using softmaker-office-nx on nixos unstable and plasma 6. The cursor shown in softmakeroffice isn't the breeze one and looks like a placeholder for me. I've compared that with the official fedora package installed in a distrobox. The breeze cursor was applied in that case.

![Image](https://github.com/user-attachments/assets/c717c9b3-af9e-4f89-a105-3f79c0b919ea)

![Image](https://github.com/user-attachments/assets/46c5fc17-ce6c-4eba-8cc3-e7ee3d32d889)

The first image shows how the cursor looks in softmaker office. The second one shows how the cursor should look. I think there might be a missing dependency.
I've also checked if it's something about plasmas svg cursors. But choosing a pixel-based cursor didn't change anything.

I am not sure if the problem only on KDE (wayland session). If someone uses softmakeroffice on a different DE or on x11 it would be nice to write down if the problem is KDE-specific.

### Steps to reproduce

1. install and open softmakeroffice
2. The cursor should be different in softmaker office than on other windows.

### Expected behaviour

The system cursor theme should be used by softmakeroffice


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4-cachyos, NixOS, 25.05 (Warbler), 25.05.20250504.979daf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`

### Notify maintainers

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
 There are no maintainers inside the build file. I've notified the last persons who worked on that package.
@liberodark @GaetanLepage 
Thank you both for initializing that package and resolving my update request the last time. :)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404363
