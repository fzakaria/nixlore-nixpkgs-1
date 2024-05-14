From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bqn: update
Date: Tue, 14 May 2024 11:46:30 +0000
Message-ID: <311543.rc1599879556@nixpkgs.nixlore.dev>
In-Reply-To: <311543@nixpkgs.nixlore.dev>
References: <311543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311543#discussion_r1599879556
X-GitHub-Login: Detegr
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

CBQN has multiple licenses nowadays, see: https://github.com/dzaima/CBQN?tab=readme-ov-file#licensing
