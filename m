From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jshelter: init at 0.18
Date: Thu, 27 Jun 2024 14:57:28 +0000
Message-ID: <322934.rc1657297837@nixpkgs.nixlore.dev>
In-Reply-To: <322934.patch.1f9dc38ca833@nixpkgs.nixlore.dev>
References: <322934@nixpkgs.nixlore.dev> <322934.patch.1f9dc38ca833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322934#discussion_r1657297837
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jshelter/package.nix b/pkgs/by-name/js/jshelter/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      cc-by-40
> +      fdl13Plus
> +      gpl3Plus
> +      mit
> +      mpl20
> +    ]; # + CC-BY-ND-4.0
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ fufexan ];

The original maintainer of this derivation is @fufexan. However, this packaging effort was made 2 year ago; please let me know if you want to be removed.
