From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 21 Feb 2026 16:57:53 +0000
Message-ID: <384728.rc2836359078@nixpkgs.nixlore.dev>
In-Reply-To: <384728.r3835689833@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.r3835689833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2836359078
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash-dedicated/package.nix b/pkgs/by-name/xa/xash-dedicated/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  dontAddPrefix = true;
> +
> +  wafConfigureFlags = [
> +    "-T release"
> +    "-d"

Is this the flag that differentiates it from `xash3d-fwgs`? Can we deduplicate the recipes by making it an overridable option?
