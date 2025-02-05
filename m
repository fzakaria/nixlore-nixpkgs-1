From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: don't build generated plugins on hydra
Date: Wed, 05 Feb 2025 10:58:47 +0000
Message-ID: <377508.c2636406303@nixpkgs.nixlore.dev>
In-Reply-To: <377508@nixpkgs.nixlore.dev>
References: <377508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377508#issuecomment-2636406303
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We might want to wait for the patch to reach nixpkgs' nixpkgs-review to avoid an addionnal step for maintainers.
> 
> Done ! We should be able to merge this now.

Unless we want to wait until 3.1.0 will get to the unstable channel 

For now, I use this overlay
https://github.com/PerchunPak/nixos-dotfiles/blob/33dc338bc2ece03d455a26df849a202205e756f7/overlays/nixpkgs-review-3.1.0/default.nix
