From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] Revert "[24.05] Revert "nixos/steam: add option fontPackages"", backport #315149
Date: Wed, 29 May 2024 17:31:57 +0000
Message-ID: <315674.r2086019834@nixpkgs.nixlore.dev>
In-Reply-To: <315674@nixpkgs.nixlore.dev>
References: <315674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315674#pullrequestreview-2086019834
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

nit:

Your first commit message is a bit weird.  It contains unneeded `[24.05]` and is not what `git revert` generates.

I think [this][1] is a good example of what the "revert-revert" commit message should look like.  It references the reverted commit and adds a reason for the revert.

[1]: https://github.com/NixOS/nixpkgs/commit/1284b4f7fa36a3e4e7f05a979f56136277ac8983

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
