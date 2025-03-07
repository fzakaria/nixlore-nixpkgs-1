From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astal: move source to a separate package
Date: Fri, 07 Mar 2025 14:37:51 +0000
Message-ID: <377238.rc1985167372@nixpkgs.nixlore.dev>
In-Reply-To: <377238.patch.eef9dd1a6dd9@nixpkgs.nixlore.dev>
References: <377238@nixpkgs.nixlore.dev> <377238.patch.eef9dd1a6dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377238#discussion_r1985167372
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
> @@ -0,0 +1,31 @@
> [...]
> +      description = "Building blocks for creating custom desktop shells (source)";
> +      longDescription = ''
> +        Please don't use this package directly, use one of subpackages in
> +        `astal` namespace. This package is just a `fetchFromGitHub`, which is
> +        reused between all subpackages.
> +      '';
> +      maintainers = with lib.maintainers; [ perchun ];
> +      platforms = lib.platforms.linux;

So `nixpkgs-review` would show only linux platforms and omit darwin
