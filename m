From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.1-unstable-2024-04-01 -> v1.6.0
Date: Sun, 15 Sep 2024 23:35:07 +0000
Message-ID: <342160.c2351834176@nixpkgs.nixlore.dev>
In-Reply-To: <342160@nixpkgs.nixlore.dev>
References: <342160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342160#issuecomment-2351834176
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I somehow managed to squash a lot of nixpkgs into one commit.

Sounds exactly like what I did! The worst thing is it's not obvious it happened until it's pushed.

Personally when I'm unsure, I make a new branch and `git cherry-pick <old>`. Now that I think about it, I bet `git commit --amend` would work and be easier, but I haven't tested it yet.
