From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Mon, 29 Jul 2024 13:42:12 +0000
Message-ID: <330303.c2255985194@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2255985194
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for chiming in on this @cafkafk, can you point me to a documented guideline or recommendation, e.g. in a README, regarding refactoring changes and commits in nixpkgs PRs? In my contributions I've come across what seemed different opinions and it'd be helpful to have a reference to check in the future and quote in reviews.

Consider it a combination of 

> Create a commit for each logical unit.

> If you have commits pkg-name: oh, forgot to insert whitespace: squash commits in this case. Use git rebase -i. See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.

This is not just a nixpkgs thing, but a general good practice

Also, it's not like this is blocking, since it's ultimately open to interpretation (and rules lawyering), I just personally wouldn't be comfortable merging it with redundant commits, and it's makes it kinda tedious to review :woman_shrugging:
