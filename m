From: "2kool4idkwhat" <2kool4idkwhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-extension-manager is broken on NixOS 24.11
Date: Thu, 21 Nov 2024 19:02:49 +0000
Message-ID: <357964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357964
X-GitHub-Login: 2kool4idkwhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`gnome-extension-manager` is broken on NixOS 24.11, only a blank window is shown when run. Terminal logs:
```
(extension-manager:18498): Gtk-CRITICAL **: 19:03:25.374: Error building template class 'ExmWindow' for an instance of type 'ExmWindow': .:0:0 Invalid object type 'ExmInstalledPage'

(extension-manager:18498): GLib-GObject-CRITICAL **: 19:03:25.823: g_object_set: assertion 'G_IS_OBJECT (object)' failed

(extension-manager:18498): GLib-GObject-CRITICAL **: 19:03:25.823: g_object_set: assertion 'G_IS_OBJECT (object)' failed

(extension-manager:18498): GLib-GObject-CRITICAL **: 19:03:25.823: g_object_set: assertion 'G_IS_OBJECT (object)' failed

(extension-manager:18498): GLib-GObject-CRITICAL **: 19:03:25.823: g_object_bind_property_full: assertion 'G_IS_OBJECT (target)' failed
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix run github:nixos/nixpkgs/nixos-24.11#gnome-extension-manager`

## Expected behavior

The app should actually display something

## Screenshots

![Screenshot From 2024-11-21 19-23-49](https://github.com/user-attachments/assets/45713e5e-1c30-4c9c-bc40-a1b3bb056d96)

## Additional context

The Flatpak version works fine

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241116.057f63b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`

## Notify maintainers

@foo-dogsquared

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357964
