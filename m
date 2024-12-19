From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package request: postgis_sfcgal postgresql/postgis extension
Date: Thu, 19 Dec 2024 09:05:44 +0000
Message-ID: <366467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366467
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# description



## Project description

postgis_sfcgal is the postgresql extension bringing sfcgal functions to postgis.

The build is integrated into postgis source code, but it is disabled by default (and so also on nixpkgs).  I plan on adding a `withSfcgal` flag to allow that.

@NixOS/geospatial any comments? I've heard the `withFoo` pattern was deprecated, but I don't have any suitable replacement... 

## Metadata

* homepage URL: https://postgis.net
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366467
