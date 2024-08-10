From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npiet: add tests, cleanup
Date: Sat, 10 Aug 2024 21:38:17 +0000
Message-ID: <333766.rc1712745970@nixpkgs.nixlore.dev>
In-Reply-To: <333766.patch.15fe3c9320be@nixpkgs.nixlore.dev>
References: <333766@nixpkgs.nixlore.dev> <333766.patch.15fe3c9320be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333766#discussion_r1712745970
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npiet/package.nix b/pkgs/by-name/np/npiet/package.nix
> @@ -40,6 +47,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.bertnase.de/npiet/";
>      license = licenses.gpl2Only;
>      platforms = platforms.unix;
> +    mainProgram = "npiet";
>      maintainers = with maintainers; [ Luflosi ];

One more thing you can do in the modernize commit is to remove the `with lib;` usage, and use `lib.licences`, `lib.platforms` and `with lib.maintainers;`.
