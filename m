From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bqn: update
Date: Wed, 15 May 2024 02:39:56 +0000
Message-ID: <311543.rc1600869992@nixpkgs.nixlore.dev>
In-Reply-To: <311543.rc1599879556@nixpkgs.nixlore.dev>
References: <311543@nixpkgs.nixlore.dev> <311543.rc1599879556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311543#discussion_r1600869992
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -121,12 +127,18 @@ stdenv.mkDerivation rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://github.com/dzaima/CBQN/";
>      description = "BQN implementation in C";
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ AndersonTorres sternenseemann synthetica shnarazk detegr ];
> -    platforms = platforms.all;
> +    license = lib.licenses.gpl3Plus;

OK!
