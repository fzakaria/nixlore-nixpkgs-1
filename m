From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libopus: adopt; modernize
Date: Wed, 12 Jun 2024 07:38:23 +0000
Message-ID: <319174.rc1635972551@nixpkgs.nixlore.dev>
In-Reply-To: <319174.patch.436cf3aae364@nixpkgs.nixlore.dev>
References: <319174@nixpkgs.nixlore.dev> <319174.patch.436cf3aae364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319174#discussion_r1635972551
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libopus/package.nix b/pkgs/by-name/li/libopus/package.nix
> @@ -68,12 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      homepage = "https://opus-codec.org/";
>      changelog = "https://gitlab.xiph.org/xiph/opus/-/releases/v${finalAttrs.version}";
> -    license = licenses.bsd3;
> -    platforms = platforms.all;
> -    maintainers = [ ];
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ getchoo ];

Feel free to also add me to the maintainers list.
