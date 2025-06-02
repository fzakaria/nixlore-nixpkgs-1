From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove `with lib` usage affecting changelog version
Date: Mon, 02 Jun 2025 06:20:17 +0000
Message-ID: <412535.c2928994654@nixpkgs.nixlore.dev>
In-Reply-To: <412535@nixpkgs.nixlore.dev>
References: <412535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412535#issuecomment-2928994654
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is automatic with the script. There's no more manual intervention.
> The proof is that yesterday I completely redid the PR from scratch.
> Because manually correcting it takes more time than simply applying the script.

It might be automatic, but the script is not simple enough to trust it 100% - as shown by https://github.com/NixOS/nixpkgs/pull/412535#issuecomment-2927522634. If we can't trust the script 100%, then we need to check all changes - and that's just too much. By slicing this into smaller pieces, where some parts *can* be trusted 100%, because they are dead simple, the remainings for later become much easier to handle for a manual review.

Also, has anything been done about the suggestion in https://github.com/NixOS/nixpkgs/pull/412535#issuecomment-2925435837 to confirm this doesn't actually change any meta attributes?
