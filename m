From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackages.ement is broken
Date: Tue, 30 Jul 2024 07:14:02 +0000
Message-ID: <331026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331026
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first issue I noticed was Error running timer 'plz--respond': (void-function persist--defvar-1).

Next, when calling ement-list-rooms I got the error Symbol's function definition is void: persist--defvar-1.

I can see that I've succesfully logged in as ement-view-room autocompletion was showing me my rooms.

See https://github.com/alphapapa/ement.el/issues/283 for context.

### Notify maintainers

@AndersonTorres

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331026
