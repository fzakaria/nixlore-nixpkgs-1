From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: Also count added packages as rebuilds
Date: Fri, 06 Dec 2024 00:35:30 +0000
Message-ID: <361206.c2521822681@nixpkgs.nixlore.dev>
In-Reply-To: <361206@nixpkgs.nixlore.dev>
References: <361206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361206#issuecomment-2521822681
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haha I guess so! I feel like `jq` hits a good spot where it's interpreted (so not needing compilation like nixpkgs-vet), not arcane (such as bash), and made for processing (unlike Nix). I'd be happy to merge a rewrite in Nix though, that's definitely more approachable 😄

FWIW I did implement this in sql using duckdb (duckdb is handy to do sql things on csv and json files, among other things)
https://github.com/paparodeo/nixpkgs/blob/eval-duckdb/ci/eval/compare.sql
tho not sure if worth pursuing further as while easier for me to deal with not sure if it is for others.
