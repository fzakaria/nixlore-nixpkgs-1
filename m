From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graphicsmagick: 1.3.42 -> 1.3.43
Date: Mon, 25 Mar 2024 13:41:52 +0000
Message-ID: <298535.rc1537619445@nixpkgs.nixlore.dev>
In-Reply-To: <298535.rc1537034174@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev> <298535.rc1537034174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535#discussion_r1537619445
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    url = "mirror://sourceforge/graphicsmagick/GraphicsMagick-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-K4hYBzLNfkCdniLGEWI4vvSuBvzaEUUb8z0ln5y/OZ8=";
> +  };
> +
> +  outputs = [ "out" "man" ];
> +
> +  patches = [
> +    ./001-disable-popen.patch

When reading a nix file, I put myself in the shoes of someone new, reading this nix file for the first time. And yes, I would like to have a comment explaining why this patch has been added and more importantly, when it is supposed to be removed (if applicable).

When doing review, I usually use this justification for missing patches: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-patch-comment.md

As you can see, it hasn't been invented by myself, but by people that are much more knowledgeable than me when it comes to Nix.

Anyway, I don't want to spend time on this too much, if you deem that it's enough to be merged, just do it, I won't interfere any more in this PR.
