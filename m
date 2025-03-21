From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsx: init at 4.19.3
Date: Fri, 21 Mar 2025 05:10:42 +0000
Message-ID: <391467.rc2006862100@nixpkgs.nixlore.dev>
In-Reply-To: <391467.rc2006040065@nixpkgs.nixlore.dev>
References: <391467@nixpkgs.nixlore.dev> <391467.rc2006040065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391467#discussion_r2006862100
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsx/package.nix b/pkgs/by-name/ts/tsx/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    # Clean up broken symlinks left behind by `pnpm prune`
> +    # https://github.com/pnpm/pnpm/issues/3645
> +    find node_modules -xtype l -delete
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,lib/tsx}

done
