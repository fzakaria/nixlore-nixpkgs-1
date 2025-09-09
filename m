From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-reader: init at 0-unstable-2025-08-29
Date: Tue, 09 Sep 2025 18:20:12 +0000
Message-ID: <418857.rc2334414564@nixpkgs.nixlore.dev>
In-Reply-To: <418857.rc2333857057@nixpkgs.nixlore.dev>
References: <418857@nixpkgs.nixlore.dev> <418857.rc2333857057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418857#discussion_r2334414564
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-reader/package.nix b/pkgs/by-name/co/cosmic-reader/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    freetype
> +    gumbo
> +    harfbuzz
> +    jbig2dec
> +    lcms2
> +    leptonica
> +    (lib.getDev libjpeg)
> +    (lib.getDev openjpeg)

~~Yes, if not, they won't have the includes~~. Nevermind.
