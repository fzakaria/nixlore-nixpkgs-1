From: "knoxode" <knoxode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Snapgene
Date: Sat, 28 Dec 2024 15:03:45 +0000
Message-ID: <368835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368835
X-GitHub-Login: knoxode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

This is a proprietary software that is often used by biological researchers for analyzing dna sequences, creating plasmids, creating primers, etc. I've had a shot at packaging it myself but I really don't have the knowledge or time to fix the ssl backend not working in my attempt. A PKGBUILD exists on the aur, which may be helpful for figuring out dependencies.

## Metadata

* homepage URL: https://www.snapgene.com/
* source URL: https://cdn.snapgene.com/downloads/SnapGene/${_pkgver_major}.x/${_pkgver_major_middle}/${version}/${pname}_${version}_linux.rpm

CURRENT VERSION source_URL(s):

https://cdn.snapgene.com/downloads/SnapGene/8.x/8.0/8.0.1/snapgene_8.0.1_linux.rpm
https://cdn.snapgene.com/downloads/SnapGene/8.x/8.0/8.0.1/snapgene_8.0.1_linux.deb
https://cdn.snapgene.com/downloads/SnapGene/8.x/8.0/8.0.1/snapgene_8.0.1_mac.dmg

* license: custom
* platforms: unix, linux, darwin, windows 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368835
