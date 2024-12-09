From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 09 Dec 2024 17:37:11 +0000
Message-ID: <357053.c2528845870@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2528845870
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So is this the plan?
> 
>     1. Tag 2.3.18 in the Nix repository
> 
>     2. Open and merge a PR for Nix 2.3.18, likely updating `lib/minver.nix` at the same time.
> 
>     3. Merge this PR

Yes, with a "2.5) Make changes in this PR accordingly".

But yeah, let's wait for the nix bump.
