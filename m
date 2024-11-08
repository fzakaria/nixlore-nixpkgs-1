From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.0 -> 0.7.1
Date: Fri, 08 Nov 2024 13:21:16 +0000
Message-ID: <354419.c2464756802@nixpkgs.nixlore.dev>
In-Reply-To: <354419@nixpkgs.nixlore.dev>
References: <354419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354419#issuecomment-2464756802
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I didn't spot it before but you committed as `nanari` instead of `aucub`?

And a nitpick: please don't rebase onto a newer master unless necessary. Luckily your changes are small, because reviewing your [force-push](https://github.com/NixOS/nixpkgs/compare/7165a98cec07e6e2b1aa04c3770019e88631cbff..686ca545f1fec40ce771d3a49ff718a602ebb52d) with all the other changes is kinda hard ;)
Just `git commit --amend` or `git rebase -i HEAD~1` will do.
