From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] virtualisation.oci-containers: document firewall bypass
Date: Thu, 18 Jul 2024 11:19:35 +0000
Message-ID: <328150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328150
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documents https://github.com/NixOS/nixpkgs/issues/111852

## Description of changes
Add a short explanation that `virtualisation.oci-containers.containers.<name>.ports` may share your port with the whole world and how to work around that.

Feel free to change the description if you have a better wording but I think it's important that people know about it.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/328150
base-commit: 603bb1447975d4d7f176c1bf0522cd339303e54a
