From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] Revert "[24.05] Revert "nixos/steam: add option fontPackages"", backport #315149
Date: Wed, 29 May 2024 16:39:40 +0000
Message-ID: <315674.r2085916359@nixpkgs.nixlore.dev>
In-Reply-To: <315674@nixpkgs.nixlore.dev>
References: <315674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315674#pullrequestreview-2085916359
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

For the second commit, please use `git cherry-pick -x` to reference the backported commit .  Here is the [doc][1].

[1]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes
