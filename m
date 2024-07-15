From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README: Adjust version digit requirement from must to should
Date: Mon, 15 Jul 2024 02:51:19 +0000
Message-ID: <327160.c2227621835@nixpkgs.nixlore.dev>
In-Reply-To: <327160@nixpkgs.nixlore.dev>
References: <327160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327160#issuecomment-2227621835
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a PR to fix this issue treewide?

There was a series of successive PRs by `@OPNA2608` to fix the ones which had `unstableGitUpdater` as their update script, but not the ones with other or no script, afaik.

> `Jun23_CHOCOPhlAnSGB_202307` is just that bit nicer than `0-Jun23_CHOCOPhlAnSGB_202307`.

I would argue that "project name" is not something that goes in a version number, and repeating the month/year twice is redundant. But since we're unlikely to convince upstream to change their versioning, we should handle it ourselves.
