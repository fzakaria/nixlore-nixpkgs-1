From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disko: 1.3.0 -> 1.4.0
Date: Wed, 06 Mar 2024 13:11:11 +0000
Message-ID: <293740.rc1514461584@nixpkgs.nixlore.dev>
In-Reply-To: <293740.patch.7a5803847756@nixpkgs.nixlore.dev>
References: <293740@nixpkgs.nixlore.dev> <293740.patch.7a5803847756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293740#discussion_r1514461584
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disko/package.nix b/pkgs/by-name/di/disko/package.nix
> @@ -4,29 +4,34 @@
> [...]
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-wOIJwAsnZhM0NlFRwYJRgO4Lldh8j9viyzwQXtrbNtM=";
> +    hash = "sha256-71S/64RbyADT6FUVJq4WLiNbmcxFvgMsSihf/C2Hgno=";
>    };
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ bash ];
>    installPhase = ''
>      mkdir -p $out/bin $out/share/disko

Pedantry: add `runHook`s.
