From: "slam-bert" <slam-bert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: init at 0.5.4
Date: Sat, 13 Jan 2024 20:56:02 +0000
Message-ID: <279958.rc1451605088@nixpkgs.nixlore.dev>
In-Reply-To: <279958.rc1449952359@nixpkgs.nixlore.dev>
References: <279958@nixpkgs.nixlore.dev> <279958.rc1449952359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279958#discussion_r1451605088
X-GitHub-Login: slam-bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    minizip
> +    qtbase
> +    qtsvg
> +    SDL2
> +    speexdsp
> +    vulkan-headers
> +    vulkan-loader
> +    which

I'm not sure if I did or not. I saw that the `mupen64plus` nixpkgs already has uses `which` as a `buildInput`, so the errors I've been reading from `ofborg` are perplexing to me.
