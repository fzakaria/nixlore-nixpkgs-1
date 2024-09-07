From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python3Packages.psycopg-pool
Date: Sat, 07 Sep 2024 19:27:03 +0000
Message-ID: <340355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340355
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest version of `python3Packages.langgraph-checkpoint-postegres` exposes a new dependency on `python3Packages.psycopg-pool`. We have an existing python3Packages.psycopg that builds psycopg-pool but doesn't appear to export it.

Out of an abundance of caution, I want to ask: should I duplicate the existing setup to build psycopg-pool standalone (and make it a dependency of the psycopg build), or is there something else I should do?

@mweinelt your thoughts please?

P.S. This is a blocker for #340224 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340355
