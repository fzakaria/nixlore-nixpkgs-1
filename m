From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 03 Jul 2024 08:32:41 +0000
Message-ID: <272380.rc1663779989@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428117719@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428117719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1663779989
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -138,6 +84,6 @@ in stdenv.mkDerivation {
>      ];
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ expipiplus1 ma27 ];
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

It builds and runs, so I'd say this can be closed. Even if there will be some issues, it will have to be set as `broken` rather than removed from `platforms`.
