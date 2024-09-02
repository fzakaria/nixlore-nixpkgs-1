From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fragment-mono: init at 1.21
Date: Mon, 02 Sep 2024 00:30:17 +0000
Message-ID: <337557.c2323568447@nixpkgs.nixlore.dev>
In-Reply-To: <337557@nixpkgs.nixlore.dev>
References: <337557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337557#issuecomment-2323568447
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A newly-added package does not need a commit for each fixup:

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

> If you have commits pkg-name: oh, forgot to insert whitespace: squash commits in this case. 
> Use git rebase -i. See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.

Fixup the three last commits into one.
