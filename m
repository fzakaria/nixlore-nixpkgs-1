From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: odrivetool
Date: Sat, 20 Jul 2024 22:27:41 +0000
Message-ID: <328758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328758
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

One of the few three-phase ESC-compatible high-precision control systems on the market, this is widely considered a de facto requirement for high precision mobile robotics systems that need top-of-the-line torque to weight ratio. The typical software stack use case here consists of mainly C/C++ for the firmware backend, with mainly Python for the frontend (although in principle it can be replaced with other frontends).

**Metadata**

* homepage URL: https://github.com/odriverobotics/ODrive
* source URL: https://odriverobotics.com/
* license: mit
* platforms: x86_64-linux

Side notes: Although the upstream repo is a monorepo containing a lot of sections of the project -- including hardware, firmware, and a userspace-side headless Python interface. The latter is the main focus of this packaging request (to with, the interactive utility `odrivetool`, Python API environment, + any relevant udev rules).

To help out, [here](https://github.com/crabdancing/nix-env-odrive/blob/master/shell.nix) is some of my own prior work getting `odrivetool` to function in a `nix develop` / `nix-shell` environment. Although, there is also some stuff in there for compiling the V3 firmware as well.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328758
