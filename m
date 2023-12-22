From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: woodpecker-*: 1.0.5 -> 2.0.0
Date: Fri, 22 Dec 2023 19:25:24 +0000
Message-ID: <267320.c1868010038@nixpkgs.nixlore.dev>
In-Reply-To: <267320@nixpkgs.nixlore.dev>
References: <267320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267320#issuecomment-1868010038
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then maybe it's not the conversion but the way yarn tries to install it? Like if I try to build the frontend byhand outside of nix, using pnpm works just fine, using yarn I get the same error about rollup. I was working on a nix pnpm fetcher for nixpkgs but that stalled because I currently have too many other things todo and I got frustrated by all the pnpm edgcases you have to consider.
