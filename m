From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Sun, 24 Nov 2024 13:29:18 +0000
Message-ID: <347275.c2496002262@nixpkgs.nixlore.dev>
In-Reply-To: <347275@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#issuecomment-2496002262
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated
> 
>     * the list of variants in the description
> 
>     * the list of changed file names in the description
> 
>     * the nix-diff outputs for built images (for those that are both in master and this branch): https://gist.github.com/phaer/f2fe4d863f831141b80938a1f6c702df
> 
> 
> The only things missing (besides testing & reviews) are
> 
>     * changelog entry & manual update on image building
> 
>     * integrating repart-built images
> 
>     * possibly a port of the nixos-generate cli for backwards compat, even though `nixos-rebuild build-image` should already have all(?) of it's features.

I think the later two do not need to be part of this pull request to keep the size of changes management. A changelog would be nice though.
