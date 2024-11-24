From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zenity - Gdk-Message: 17:02:38.640: Error 71 (Protocol error) dispatching to Wayland display.
Date: Sun, 24 Nov 2024 22:18:50 +0000
Message-ID: <358827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358827
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`zenity` fails with an error and doesn't display its GUI. The error is:

`Gdk-Message: 17:02:38.640: Error 71 (Protocol error) dispatching to Wayland display.`

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix shell nixpkgs#zenity`
2. `zenity --error --text "This is a test."`

## Expected behavior

I expected a Zenity dialog to appear.

## Additional context

- My Wayland compositor is Hyprland.
- The WAYLAND_DISPLAY environment variable is set.
- I don't have issues with other GTK applications.
- I've had success with Zenity beforehand. I don't use Zenity regularly, so I can't specify a working Nixpkgs revision.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 25.05 (Warbler), 25.05.20241114.6e88b61`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/d80cc94kdas9nn5ayclpgpg33j1clhii-source`

## Notify maintainers

@trofi

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358827
