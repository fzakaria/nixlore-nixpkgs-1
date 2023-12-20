From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2modman: update electron version
Date: Wed, 20 Dec 2023 06:15:30 +0000
Message-ID: <273455.rc1432291792@nixpkgs.nixlore.dev>
In-Reply-To: <273455.rc1432186523@nixpkgs.nixlore.dev>
References: <273455@nixpkgs.nixlore.dev> <273455.rc1432186523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273455#discussion_r1432291792
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -114,5 +114,6 @@ stdenv.mkDerivation rec {
>      license = licenses.mit;
>      maintainers = with maintainers; [ aidalgol huantian ];
>      inherit (electron.meta) platforms;
> +    mainProgram = pname;

Fixed in https://github.com/NixOS/nixpkgs/pull/275499
