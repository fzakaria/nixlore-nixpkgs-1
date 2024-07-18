From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Carla package segfault
Date: Thu, 18 Jul 2024 21:49:55 +0000
Message-ID: <328241.c2237681253@nixpkgs.nixlore.dev>
In-Reply-To: <328241@nixpkgs.nixlore.dev>
References: <328241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328241#issuecomment-2237681253
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case you can check https://github.com/NixOS/nixpkgs/branch_commits/520ba7d7b118d7b59836573bc2e9fe55390c1cbc to see what branches contain the fix (currently only `staging` does).

EDIT: https://nixpk.gs/pr-tracker.html?pr=325983 might be more reliable, or might have to use the non-merge commit (0a35e77651202c8cb3f99444db582f1a351080cc)?
