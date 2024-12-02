From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME does not support automatic brightness
Date: Mon, 02 Dec 2024 02:55:41 +0000
Message-ID: <360953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360953
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I am using NixOS 25.05 on an older Retina MacBook Pro (MacBookPro11,1). Under my previous installation of Fedora Silverblue, I was able to toggle an automatic screen brightness feature out of the box under *Settings* > *Power* > *Power Saving.* This appears to be missing in NixOS.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install NixOS, GDM and GNOME
2. Attempt to use automatic brightness

## Expected behavior

Automatic brightness is available under the GNOME Desktop Environment.

## Screenshots

## Additional context

On my MacBook, the contents of

- `/sys/class/hwmon/hwmon2/device/light`
- `/sys/bus/iio/devices/iio:device0/in_illuminance_raw`

correlate with brightness when I put a flashlight near the ambient light sensor, so I think the kernel is already configured correctly. Maybe we just need a small tweak in Systemd/DBus/GNOME?

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 25.05 (Warbler), 25.05.20241130.4703b8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/ghh70y72vgas7f7pb7fasvksa2h9yxxr-source`
```
## Notify maintainers

@NixOS/gnome

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360953
