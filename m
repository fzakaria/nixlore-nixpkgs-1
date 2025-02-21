From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace gitUpdater with nix-update-script (part 1)
Date: Fri, 21 Feb 2025 23:07:44 +0000
Message-ID: <383218.c2675794638@nixpkgs.nixlore.dev>
In-Reply-To: <383218@nixpkgs.nixlore.dev>
References: <383218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383218#issuecomment-2675794638
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-update-script` uses https://github.com/Mic92/nix-update, which I'm not a big fan of because it tries to guess. [`gitUpdater`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/git-updater.nix) is Git-specific and doesn't do any guessing. I think both have their purposes, but I'd favor moving towards more specific updaters rather than generic ones.

What does nix-update-script have to guess in contrast to gitUpdater without any passed argunents?

I am in favor for using nix-update-script because it can replace both git and unstableGit updaters while providing more features. Also it feels not right to have separate scripts for git and unstableGit, and also one combined script for bitbuckert, crate, gitea, github, gitlab, npm, pypi, rubygems, savannah, sourcehut at the same time.
