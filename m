From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] super-productivity: 9.0.5 -> 10.0.2
Date: Mon, 09 Sep 2024 14:47:54 +0000
Message-ID: <340675.rc1750411367@nixpkgs.nixlore.dev>
In-Reply-To: <340675.patch.a0832b2a06f7@nixpkgs.nixlore.dev>
References: <340675@nixpkgs.nixlore.dev> <340675.patch.a0832b2a06f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340675#discussion_r1750411367
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
> @@ -41,11 +42,12 @@ stdenv.mkDerivation rec {
> [...]
> +    downloadPage = "https://github.com/johannesjo/super-productivity";
>      license = licenses.mit;
>      platforms = [ "x86_64-linux" ];
>      maintainers = with maintainers; [ offline ];
>      mainProgram = "super-productivity";
>    };
> -}
> +}

This change isn't needed either (and is flagged by CI)
