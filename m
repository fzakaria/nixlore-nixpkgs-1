From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Basalt for Monado
Date: Sun, 10 Mar 2024 15:55:58 +0000
Message-ID: <294764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294764
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
[Basalt for Monado](https://gitlab.freedesktop.org/mateosss/basalt) is a fork of [Basalt](https://gitlab.com/VladyslavUsenko/basalt), the implementation of a [Visual-Inertial Mapping with Non-Linear Factor Recovery](https://vision.in.tum.de/research/vslam/basalt) algorithm, for use on [Monado](https://monado.freedesktop.org/), as mentioned in https://github.com/NixOS/nixpkgs/pull/245005.

There are some dependencies that need to be on nixpkgs for basalt to be packaged:
- [x] [Sophus](https://github.com/strasdat/Sophus) - https://github.com/NixOS/nixpkgs/pull/294742
- [x] [OpenGV](https://github.com/laurentkneip/opengv) - https://github.com/NixOS/nixpkgs/pull/293265
- [x] ~[Pangolin v0.6](https://github.com/stevenlovegrove/Pangolin/tree/v0.6) - https://github.com/NixOS/nixpkgs/pull/293337~ Overriden pangolin with patches

**Metadata**

* homepage URL: https://gitlab.freedesktop.org/mateosss/basalt
* source URL: https://gitlab.freedesktop.org/mateosss/basalt
* license: bsd3
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294764
