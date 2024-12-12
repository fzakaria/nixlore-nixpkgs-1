From: "chadillac" <chadillac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_python3_packages_webexteamsdk_3.11-3.12_?= =?utf-8?q?=E2=86=92_/dev/null?=
Date: Thu, 12 Dec 2024 16:27:47 +0000
Message-ID: <364649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364649
X-GitHub-Login: chadillac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package Information

- Package name: python311packages.webexteamssdk & python312packages.webexteamssdk
- Latest released version: 2.0.1
- Current version on the unstable channel: 2.0.1
- Current version on the stable/release channel: 2.0.1

## Checklist

- [ ] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

## Notify maintainers

@fabaff appears to be the maintainer of both `webexteamssdk` and `webexpythonsdk`

---

Note for maintainers: Please tag this issue in your PR.

Cisco stopped packaging `webexteamssdk` @ v1.7 with Python 3.10, and with the move to 3.11+ have renamed the underlying library `webexpythonsdk` and moved to v2.  These changes include renaming directories in the site-packages path and introduces breaking changes in 3.11+ instances as `webexteamssdk` imports can't be found.

There is an existing `python311packages.webexpythonsdk` and `python312packages.webexpythonsdk` that should be used, and the `webexteamssdk` packages shouldn't be built or distributed beyond v1.7 or `python310packages.*`, as they're technically not packaged by Cisco and unsupported as well as functionally broken in practice.

https://pypi.org/project/webexteamssdk/
https://pypi.org/project/webexpythonsdk/

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364649
