From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs updater: trivialBuild -> melpaBuild
Date: Mon, 22 Jul 2024 01:18:00 +0000
Message-ID: <329008.c2241871565@nixpkgs.nixlore.dev>
In-Reply-To: <329008@nixpkgs.nixlore.dev>
References: <329008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329008#issuecomment-2241871565
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should use the tools we recommend to the community

`melpaBuild` is recommended for most cases but not all.  There are [cases][1] where `trivialBuild` is better.  There are cases where `trivialBuild` is equally good, such as here.  There are also cases where `elpaBuild` is equally good.


> it is a good thing to be consistent.

Consistence without cost is good.  Consistence at the cost of more noisy git history is a judgement call, I guess.  If changes for `version` and `hash` are factored out into different commits and changes for `src.repo`, `src.owner` and moving lines are removed, the git history is less noisy.  Then I may support this change.

[1]: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-2227851632
