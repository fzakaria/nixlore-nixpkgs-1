From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codebook: init at 0.2.9
Date: Fri, 18 Apr 2025 06:52:37 +0000
Message-ID: <398406.rc2050172702@nixpkgs.nixlore.dev>
In-Reply-To: <398406.rc2048399505@nixpkgs.nixlore.dev>
References: <398406@nixpkgs.nixlore.dev> <398406.rc2048399505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398406#discussion_r2050172702
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codebook/package.nix b/pkgs/by-name/co/codebook/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "Unholy spellchecker for code";
> +    homepage = "https://github.com/blopker/codebook";
> +    changelog = "https://github.com/blopker/codebook/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      jpds
> +    ];
> +    platforms = with lib.platforms; unix ++ windows;

This is a trivial non-issue that I don't think it was worth arguing about in the first place (CC @awwpotato )
