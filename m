From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] SDL2_sound: 2.0.1 -> 2.0.4; modernize
Date: Thu, 26 Jun 2025 14:34:44 +0000
Message-ID: <420257.rc2169226632@nixpkgs.nixlore.dev>
In-Reply-To: <420257.patch.d226b8e98f88@nixpkgs.nixlore.dev>
References: <420257@nixpkgs.nixlore.dev> <420257.patch.d226b8e98f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420257#discussion_r2169226632
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL2_sound/package.nix b/pkgs/by-name/sd/SDL2_sound/package.nix
> @@ -2,53 +2,52 @@
> [...]
> +      zlib
> +
> +      # various vendored decoders
> +      publicDomain
> +
> +      # timidity
> +      artistic1
> +      lgpl21Only

How viable would it be to unvendor timidity and link ours into SDL2_sound? Typically unvendoring should be preferred if possible.
