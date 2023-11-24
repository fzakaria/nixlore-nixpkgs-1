From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: ansel
Date: Fri, 24 Nov 2023 01:10:27 +0000
Message-ID: <269535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269535
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

From the [project](https://ansel.photos/en/):

> Ansel is an open-source photo-editing software for digital artists, designed to help you achieve your own interpretation of raw digital photographs.

This is a fork of Darktable, and should have a [very similar derivation](https://news.ycombinator.com/item?id=38398793), the only major difference being the source:

    src = fetchgit {
      url = "https://github.com/aurelienpierreeng/ansel.git";
      rev    = "f7669af89a71882ebad15982d698b8df7e6c6ce8";
      sha256 = "sha256-FI6dKUrmtTG7DIV0MmY6XdqlUpqdt7boKuXKU6CywjA=";
      fetchSubmodules = true;
    };

**Metadata**

* homepage URL: https://ansel.photos/
* source URL: https://github.com/aurelienpierreeng/ansel
* license: gpl3
* platforms: linux, otherwise unknown

**Priorities**

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269535
