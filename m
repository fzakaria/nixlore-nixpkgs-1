From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace gitUpdater with nix-update-script (part 1)
Date: Fri, 21 Feb 2025 19:42:41 +0000
Message-ID: <383218.c2675401645@nixpkgs.nixlore.dev>
In-Reply-To: <383218@nixpkgs.nixlore.dev>
References: <383218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383218#issuecomment-2675401645
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-update-script` uses https://github.com/Mic92/nix-update, which I'm not a big fan of because it tries to guess. [`gitUpdater`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/git-updater.nix) is Git-specific and doesn't do any guessing. I think both have their purposes, but I'd favor moving towards more specific updaters rather than generic ones.
