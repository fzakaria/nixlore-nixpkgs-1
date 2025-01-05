From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Wallos
Date: Sun, 05 Jan 2025 17:38:44 +0000
Message-ID: <371200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371200
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

Wallos is an open-source personal subscription tracker. It is build using PHP 8.2, SQLite and an HTTP server like Apache or NGINX.

With some guidance I'd be more than happy to add the package myself. I have no experience with PHP packaging. And Wallos doesn't seem to use the composer package manager, which would make this easier.

Additionally, I do not know what the go-to is for these type of applications. Do you just copy them to `/var/www/html`? The application seems to rely on a writable application directory for the database.

## Metadata

* homepage URL: https://github.com/ellite/Wallos
* source URL: https://github.com/ellite/Wallos
* license: gpl3
* platforms: all

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371200
