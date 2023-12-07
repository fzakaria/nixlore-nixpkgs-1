From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomnatong: init at 5.07
Date: Thu, 07 Dec 2023 23:04:07 +0000
Message-ID: <269224.rc1419750671@nixpkgs.nixlore.dev>
In-Reply-To: <269224.rc1412766359@nixpkgs.nixlore.dev>
References: <269224@nixpkgs.nixlore.dev> <269224.rc1412766359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269224#discussion_r1419750671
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

I've updated this to not use any prebuild assets.
Also after checking the fonts further the "light" variant appears as and is treated like the regular font, so I saw little benefit to generating/installing it.
