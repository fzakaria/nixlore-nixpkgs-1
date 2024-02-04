From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_protonvpn-gui_4.1.0-unstable-2023-10-25_?= =?utf-8?q?=E2=86=92_4.1.10?=
Date: Sun, 04 Feb 2024 21:43:55 +0000
Message-ID: <286374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286374
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: protonvpn-gui
- Latest released version: [4.1.10](https://github.com/ProtonVPN/proton-vpn-gtk-app/releases/tag/v4.1.10)

- Current version on the unstable channel: 4.1.0-unstable-2023-10-25
- Current version on the stable/release channel: 1.12.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@WolfangAukang

-----

Note for maintainers: Please tag this issue in your PR.
---

Strange situation
----
I don't know how should it be resolved, so i'll try to describe current state:
- this package was linked to repository which is archived -> [linux-app](https://github.com/ProtonVPN/linux-app)
- new repository was created by ProtonVPN -> [proton-vpn-gtk-app](https://github.com/ProtonVPN/proton-vpn-gtk-app/tags)
- current master is outdated and is using new repository
- current stable (23.11) is using old repository and does not work at all #128114

It's ok to migrate from one application (repository) to other using same package name? That is, from the user's perspective, it may be the same application, but let's say newer, completely rewritten version. On the other hand, it's totally different application builded with gtk.

TODO:
- [x] update master
- [ ] update 23.11

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286374
