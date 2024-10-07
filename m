From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_flexcpp_2.05.00_=E2=86=92_2.16.00?=
Date: Mon, 07 Oct 2024 09:23:51 +0000
Message-ID: <347051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347051
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: flexcpp
- Latest released version: 2.16.00

- Current version on the unstable channel: 2.05.00
- Current version on the stable/release channel: 2.05.00

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Other Information**

- This package has no maintainers now.
- Since 2.07.00, the source of flexcpp has been moved to gitlab.
- Flexcpp is the dependency of [bisoncpp](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/development/tools/parsing/bisonc++/default.nix#L49), because the author fbb-git has introduced breaking changed when updating the minor version, simply updating the package may break bisoncpp. I recommend to update these two packages together (they are not dependencies of any other packages).

**Notify maintainers**

@nckx added this package and updated this to 2.05.00 but he was not a Nixpkgs maintainer since 2018.

@pSub the maintainer of icmake and yodl, the dependencies of flexcpp (and most of fbb-git's projects).

I also volunteer to become a maintainer of this package (and bisoncpp).

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347051
