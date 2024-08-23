From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: QIDISlicer
Date: Fri, 23 Aug 2024 21:06:00 +0000
Message-ID: <336869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336869
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

>QIDISlicer is a professional 3D printer slicing software，which is perfectly compatible with all printers and 3D printing filaments of QIDI Technology. Multi-platform support, simple inerface, easy to use, complate functions, easy to learn 3D printing. [sic]

This is essentially a PrusaSlicer fork for QIDI's printers.

I have started work on a derivation based on [PrusaSlicer](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/prusa-slicer/default.nix), but am having issues with linking: [qidislicer.nix](https://github.com/user-attachments/files/16733660/qidislicer.nix.txt)

**Metadata**

* homepage URL: https://qidi3d.com/pages/software-firmware
* source URL: https://github.com/QIDITECH/QIDISlicer
* license: agpl3
* platforms: linux, darwin
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

Status update: I get a WebKit linking error at around 99%. I'll keep playing around with dependencies, but as my hardware is fairly weak I can only compile when I don't need my computer for anything else. I may consider wrapping their AppImage in the meantime.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336869
