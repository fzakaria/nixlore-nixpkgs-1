From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_element-desktop-wayland_=E2=86=92_element-deskt?= =?utf-8?q?op?=
Date: Thu, 21 Nov 2024 21:04:01 +0000
Message-ID: <357998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357998
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Should we remove element-desktop-wayland?**

The [package search for element-desktop](https://search.nixos.org/packages?channel=unstable&query=element-desktop) returns two packages:
- `element-desktop`
- `element-desktop-wayland`



## Experienced behavior

For a while I was using `element-desktop-wayland` on a GNOME Wayland session as the name suggested that one should use it when on Wayland. If I remember correctly, the other package `element-desktop` used to not start correctly on Wayland.

As I recently had troubles to log into my matrix account with `element-desktop-wayland`, I gave `element-desktop` another try. As of now, it works fine with Wayland and seems to be more up to date.

This leaves the question: **Is the separate package `element-desktop-wayland` still required or can we remove it?**

## No maintainers

On the package search, there are no maintainers assigned to `element-desktop-wayland`. Is it orphaned or do the `element-desktop` maintainers care for it?

## Notify maintainers

At first, let's just notify three: @FriedrichAltheide @Ma27 @mguentner

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357998
