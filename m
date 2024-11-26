From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wiki-js: ssl to database & dynamic user issue
Date: Tue, 26 Nov 2024 03:01:11 +0000
Message-ID: <359176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359176
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

There are two bugs I experience during my deployment:

1. There is no `ssl` option in settings.db which renders connection to a non-ssl postgresql server impossible.
2.  Dynamic user scenario for wiki-js makes providing `environmentFile` impossible in secure way using secrets, as it must be public for wiki-js to read the content.
 
## Notify maintainers

@ma27

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359176
