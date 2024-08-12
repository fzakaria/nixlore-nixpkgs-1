From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npiet: add tests, cleanup
Date: Mon, 12 Aug 2024 21:46:53 +0000
Message-ID: <333766.rc1714402984@nixpkgs.nixlore.dev>
In-Reply-To: <333766.rc1712745970@nixpkgs.nixlore.dev>
References: <333766@nixpkgs.nixlore.dev> <333766.rc1712745970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333766#discussion_r1714402984
X-GitHub-Login: Luflosi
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

I'm still very much on the fence about the use of `with lib;` in `meta` but I have decided to apply your suggestion.
