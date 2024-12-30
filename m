From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm: 7.0.4 -> 7.0.6
Date: Mon, 30 Dec 2024 14:49:04 +0000
Message-ID: <368938.rc1899594038@nixpkgs.nixlore.dev>
In-Reply-To: <368938.patch.c1c2771ac6ce@nixpkgs.nixlore.dev>
References: <368938@nixpkgs.nixlore.dev> <368938.patch.c1c2771ac6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368938#discussion_r1899594038
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecm/package.nix b/pkgs/by-name/ec/ecm/package.nix
> @@ -33,8 +40,8 @@ stdenv.mkDerivation {
>    meta = {
>      description = "Elliptic Curve Method for Integer Factorization";
>      mainProgram = "ecm";
> -    license = lib.licenses.gpl2Plus;
> -    homepage = "http://ecm.gforge.inria.fr/";
> +    license = lib.licenses.gpl3;

Please specify gpl3Plus or gpl3Only.
