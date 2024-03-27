From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs metadata report
Date: Wed, 27 Mar 2024 22:58:27 +0000
Message-ID: <299605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299605
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generated using `nix eval 'github:lolbinarycat/nur-packages#nixpkgs-url-list' | jq -r '.[]' | sort | uniq | sort -R | nix run github:lolbinarycat/nur-packages#fast-check-urls` (warning: the first `nix eval` is very memory intensive)

there are 42 728 unique metadata urls in nixpkgs.

there are 1078 urls that return a 4xx status

there are 53 urls that return a 5xx status

there are 250 urls that fail to resolve

there are 6 urls that are syntactically invalid

[full logs here](https://gist.github.com/lolbinarycat/1c7dfcc386806e9d8867277d94fdd4c1)

noteworthy repeated errors:
1. interpolating version into changelog improperly
2. forgetting to add `https://`
3. using github.com instead of github.io

most of the rest of the failures are:
1. transient server error
2. 403 errors (either due to anti-scraping policies, or pages that actually need a login)
3. pages that have been moved but not redirected
4. pages and sites that have vanished
5. emacs elpa packages that inexplicibly do not have an html page

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299605
