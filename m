From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillatd: init vanillatd and vanillara
Date: Wed, 08 Jan 2025 00:43:26 +0000
Message-ID: <370873.rc1906195200@nixpkgs.nixlore.dev>
In-Reply-To: <370873.patch.88dfa61caa91@nixpkgs.nixlore.dev>
References: <370873@nixpkgs.nixlore.dev> <370873.patch.88dfa61caa91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370873#discussion_r1906195200
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
> @@ -0,0 +1,264 @@
> [...]
> +    homepage = "https://github.com/TheAssemblyArmada/Vanilla-Conquer";
> +    license = with lib.licenses; [ gpl3Only ];
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
> +    platforms = with lib.platforms; darwin ++ linux;
> +  };
> +  passthru = rec {
> +    packages =

I'd split this into another file. (This is one of the longest nix expression I have seen on Nixpkgs)

Otherwise looks fine
