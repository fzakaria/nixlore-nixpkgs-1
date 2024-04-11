From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devilutionx: 1.4.1 -> 1.5.2
Date: Thu, 11 Apr 2024 12:09:19 +0000
Message-ID: <303308.rc1560924388@nixpkgs.nixlore.dev>
In-Reply-To: <303308.patch.4d17d84209da@nixpkgs.nixlore.dev>
References: <303308@nixpkgs.nixlore.dev> <303308.patch.4d17d84209da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303308#discussion_r1560924388
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -107,6 +107,7 @@ stdenv.mkDerivation rec {
>      mv devilutionx.app $out/Applications
>    '' else ''
>      install -Dm755 -t $out/bin devilutionx
> +    install -Dm755 -t $out/bin devilutionx.mpq

Is this needed for Darwin as well?
