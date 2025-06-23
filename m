From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 21.0.0 -> 21.1.0
Date: Mon, 23 Jun 2025 23:11:11 +0000
Message-ID: <419405.rc2162669332@nixpkgs.nixlore.dev>
In-Reply-To: <419405.patch.34519077d014@nixpkgs.nixlore.dev>
References: <419405@nixpkgs.nixlore.dev> <419405.patch.34519077d014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419405#discussion_r2162669332
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-town/package.nix b/pkgs/by-name/gi/git-town/package.nix
> @@ -13,7 +13,7 @@

Commit title nitpick (thanks GitHub for still not having the option to do that):

nixpkgs does not use conventional commits, in particular the part before `:` is used to decide which tests to run (so currently it tries to run tests for `
chore(git-town)`, which does not exist).
