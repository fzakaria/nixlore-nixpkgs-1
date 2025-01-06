From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: raylib
Date: Mon, 06 Jan 2025 09:08:47 +0000
Message-ID: <371367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371367
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Use wayland (In my case, Hyprland)
2. Build raylib

## Build log

Build Log
CMake Error at src/external/glfw/src/CMakeLists.txt:186 (message):
  RandR headers not found; install libxrandr development package

## Additional context

Adding these packages to `propagatedBuildInputs` fixes all build issues.
xorg.libXi
xorg.libXrandr
 xorg.libXcursor
xorg.libXinerama

## Metadata

## Notify maintainers

@diniamo

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371367
