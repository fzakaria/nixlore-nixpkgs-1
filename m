From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proposal: make `meta.homepage` single-value
Date: Tue, 19 Mar 2024 15:33:01 +0000
Message-ID: <297205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297205
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the only package i could find with multiple homepages is `osmctools`, and search.nixos.org [doesn't even render it properly](https://search.nixos.org/packages?channel=23.11&show=osmctools&from=0&size=50&sort=relevance&type=packages&query=osmctools), and i'm not sure how you even would make a UI present this in a way that makes intuitive sense.

for osmctools specifically, since it links to a wiki, i would recommend making a new wiki page Osmctools that links to the subpages for each individual tool, and making that the homepage.

i'm open to feedback though, maybe there's something important i'm missing.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297205
