From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed: 2022.08.11 -> 2024.02.22
Date: Sat, 30 Mar 2024 00:31:43 +0000
Message-ID: <298840.rc1544977027@nixpkgs.nixlore.dev>
In-Reply-To: <298840.patch.df89f69f1985@nixpkgs.nixlore.dev>
References: <298840@nixpkgs.nixlore.dev> <298840.patch.df89f69f1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298840#discussion_r1544977027
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xed/default.nix b/pkgs/development/libraries/xed/default.nix
> @@ -10,19 +10,19 @@ let
>        owner = "intelxed";
>        repo = "mbuild";
>        rev = "v${version}";
> -      sha256 = "sha256-eOAqmoPotdXGcBmrD9prXph4XOL6noJU6GYT/ud/VXk=";
> +      sha256 = "sha256-nVHHiaPbf+b+RntjUGjLLGS53e6c+seXIBx7AcTtiWU=";

the version didn't change but the hash did, any idea why?
