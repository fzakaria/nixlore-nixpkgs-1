From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 09 Dec 2024 17:32:40 +0000
Message-ID: <357053.c2528831934@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2528831934
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wolfgangwalther [NixOS/nix#12026](https://github.com/NixOS/nix/pull/12026)

This is merged (thank you @edolstra!).

So is this the plan?

1. Tag 2.3.18 in the Nix repository
2. Open and merge a PR for Nix 2.3.18, likely updating `lib/minver.nix` at the same time.
3. Merge this PR

Let me know @Ma27 @wolfgangwalther
