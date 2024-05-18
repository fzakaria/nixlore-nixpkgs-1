From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: repology
Date: Sat, 18 May 2024 21:25:18 +0000
Message-ID: <312744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312744
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Repology is a packaging hub, providing users with comparisons of statistics of packages. For  example, which pkgs are available in which versions and repositories.

I would find it interesting to run my own instance of repology, scraping e.g. company internal (RPM, DEB) repositories, GitLab for new version tags etc. This would allow for easy comparison of available packages and versions. For example the organization may run its own customized Linux distro (e.g. spun-off Debian; using regular snapshots of upstream repos) with branches for the integration of internal software (e.g. stable, testing/development versions of the distro).

This would need packaging of the software components of repology as well as NixOS modules.

**Metadata**

* homepage URL: https://repology.org/
* source URL: https://github.com/repology/repology-updater, https://github.com/repology/repology-rules, https://github.com/repology/repology-webapp
* license: GPL-3.0 or later
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312744
