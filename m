From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxpaint: add mainProgram and use finalAttrs
Date: Sun, 22 Sep 2024 14:47:52 +0000
Message-ID: <343734.rc1770571159@nixpkgs.nixlore.dev>
In-Reply-To: <343734.patch.b5b94409797c@nixpkgs.nixlore.dev>
References: <343734@nixpkgs.nixlore.dev> <343734.patch.b5b94409797c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343734#discussion_r1770571159
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tuxpaint/default.nix b/pkgs/games/tuxpaint/default.nix
> @@ -28,13 +28,14 @@ let
>      url = "mirror://sourceforge/project/tuxpaint/tuxpaint-stamps/2024-01-29/tuxpaint-stamps-2024.01.29.tar.gz";
>      hash = "sha256-GwJx9tqaX7I623tJQYO53iiaApZtYsTLQw2ptBIFlKk=";
>    };
> +
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

and `finalAttrs` 🙃
