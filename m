From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.4.557 -> 1.5.53
Date: Tue, 02 Jul 2024 15:20:00 +0000
Message-ID: <323970.rc1662737949@nixpkgs.nixlore.dev>
In-Reply-To: <323970.patch.9b7cc85d7999@nixpkgs.nixlore.dev>
References: <323970@nixpkgs.nixlore.dev> <323970.patch.9b7cc85d7999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323970#discussion_r1662737949
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -19,10 +19,10 @@
>  
>  stdenv.mkDerivation (final: {
>    pname = "quarto";
> -  version = "1.4.557";
> +  version = "1.5.52";

there's a 1.5.53 already, can you update to that version instead?
