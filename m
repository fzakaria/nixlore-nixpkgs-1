From: "offby0point5" <offby0point5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: some versions of nextcloud29Packages are incompatible with Nextcloud 29
Date: Thu, 23 May 2024 18:22:06 +0000
Message-ID: <314051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314051
X-GitHub-Login: offby0point5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recognized two apps got disabled after an upgrade of my cloud due to incompatible versions:

- Package name: nextcloud29Packages.tasks
- Latest released version: 0.16.0

- Current version on master: 0.15.0
---
- Package name: nextcloud29Packages.groupfolders
- Latest released version: 17.0.0

- Current version on master: 16.0.5

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

I already updated them in #313959
#312128 and #311115 both update tasks but not groupfolders

**Notify maintainers**
@schneefux @bachp @globin @ma27

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314051
