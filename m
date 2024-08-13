From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Tue, 13 Aug 2024 12:23:45 +0000
Message-ID: <325479.rc1715203211@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1715203211
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,63 +316,137 @@ rec {
> [...]
> +    ## `lib.fixedPoints.composeManyExtensions` educational example without `lib.extends`
>  
> -  /**
> -    Compose several extending functions of the type expected by 'extends' into
> -    one where changes made in preceding functions are made available to
> -    subsequent ones.
> +    :::{.warning}
> +    This is a purely educational example

I suggest not relying on the current order of examples. Given examples are collected, they may be viewed out of context. Use a link instead of a verbal reference.
