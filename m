From: "istudyatuni" <istudyatuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dolphin kvantum theme broke after update
Date: Thu, 14 Nov 2024 19:21:35 +0000
Message-ID: <355977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355977
X-GitHub-Login: istudyatuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I updated nixpkgs from 4aa36568d413aca0ea84a1684d2d46f55dbabad7 (2024-11-05) to dc460ec76cbff0e66e269457d7b728432263166c (2024-11-11) with `nix flake update nixpkgs`, after that theme, configured via kvantum, broke

- upd: still broken on fa42b5a5f401aab8a32bd33c9a4de0738180dc59 (2024-11-28)
- upd: still broken on 22c3f2cf41a0e70184334a958e6b124fb0ce3e01 (2024-12-07)

## Steps To Reproduce

Steps to reproduce the behavior:

1. Update to latest nixos-unstable (dc460ec76cbff0e66e269457d7b728432263166c)
2. Install kvantum
3. In system config:
    ```nix
    qt = {
      enable = true;
      platformTheme = "qt5ct";
      style = "kvantum";
    };
    ```
5. Launch dolphin

## Expected behavior

Dolphin theme looks good

## Screenshots

screenshot

![image](https://github.com/user-attachments/assets/90d8d315-8427-4278-b957-219ff86f3dae)

Similar problem with defualt kvantum theme

## Additional context

I use wayland + sway

Probably it's similar to #355602, but I'm not sure

Off-topic, but dark themes is regularly broke (at least for me) in dolphin with similar problem (zebra stripes), not only on NixOS

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241111.dc460ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/4r8s42c9mwfvgdlxv0izb1cmlzrsb5nz-source`
## Notify maintainers

@Scrumplex
@Flakebi

@K900

_I copied maintainers from linked issue_

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355977
