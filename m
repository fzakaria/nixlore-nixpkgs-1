From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaktc: init at 0.23.5
Date: Mon, 28 Jul 2025 21:12:11 +0000
Message-ID: <420832.rc2237874446@nixpkgs.nixlore.dev>
In-Reply-To: <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
References: <420832@nixpkgs.nixlore.dev> <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420832#discussion_r2237874446
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaktc/package.nix b/pkgs/by-name/mf/mfaktc/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    maintainers = with lib.maintainers; [ dstremur ];
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +    badPlatforms = [
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

This seems to be a long way just to say `platforms = [ "x86_64-linux" ]`.
