From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Sat, 02 Dec 2023 23:58:03 +0000
Message-ID: <270537.c1837284230@nixpkgs.nixlore.dev>
In-Reply-To: <270537@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#issuecomment-1837284230
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it again, this does sound distinct enough that maybe it shouldn't be shared with `pkgs/by-name`. Especially since the latter comes with its own CI checking tool (`pkgs/tests/nixpkgs-check-by-name`) and [an RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md).

I'm afraid I don't have a lot of capacity to review this right now though, I hope others can help out with this.
