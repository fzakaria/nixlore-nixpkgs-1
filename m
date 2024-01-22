From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitlab: Add CI database connection for >=15.9
Date: Mon, 22 Jan 2024 15:58:47 +0000
Message-ID: <282935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282935
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Single database connections have been [deprecated](https://docs.gitlab.com/ee/update/deprecations.html#single-database-connection-is-deprecated) in GitLab 15.9 and are scheduled for removal in GitLab 17.0.

An attempt to add a second database connection has been made in #274518 (thanks, Tom ♥) but had to be reverted again because it broke git clones over ssh.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282935
