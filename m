From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isa-l_crypto: init at 2.25.0
Date: Wed, 29 Jan 2025 13:57:57 +0000
Message-ID: <377499.rc1933931498@nixpkgs.nixlore.dev>
In-Reply-To: <377499.patch.5fc09a5b5c56@nixpkgs.nixlore.dev>
References: <377499@nixpkgs.nixlore.dev> <377499.patch.5fc09a5b5c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377499#discussion_r1933931498
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isa-l_crypto/package.nix b/pkgs/by-name/is/isa-l_crypto/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    license = lib.licenses.bsd3;
> +    homepage = "https://github.com/intel/isa-l_crypto";
> +    changelog = "https://github.com/intel/isa-l_crypto/releases/tag/v${finalAttrs.version}";
> +    platforms = lib.platforms.all;
> +    maintainers = [ lib.maintainers.mehrdad ];
> +    badPlatforms = [
> +      "aarch64-darwin"
> +    ];

not blocking but is a strange way of ordering everything.
