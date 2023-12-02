From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomnatong: init at 5.07
Date: Sat, 02 Dec 2023 14:30:43 +0000
Message-ID: <269224.rc1412808294@nixpkgs.nixlore.dev>
In-Reply-To: <269224.rc1412766359@nixpkgs.nixlore.dev>
References: <269224@nixpkgs.nixlore.dev> <269224.rc1412766359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269224#discussion_r1412808294
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomnatong/package.nix b/pkgs/by-name/no/nomnatong/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    homepage = "http://nomfoundation.org/nom-tools/Nom-Font";
> +    description = "The Hán-Nôm Coded Character Set and Nom Na Tong Regular Reference Font";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ eclairevoyant ];
> +    platforms = lib.platforms.all;
> +  };

This isn't really "bytecode" is it? It's a font file
