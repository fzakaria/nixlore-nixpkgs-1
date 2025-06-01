From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: add max06 as maintainer
Date: Sun, 01 Jun 2025 20:10:42 +0000
Message-ID: <413019.rc2119535008@nixpkgs.nixlore.dev>
In-Reply-To: <413019.patch.2dedc5349140@nixpkgs.nixlore.dev>
References: <413019@nixpkgs.nixlore.dev> <413019.patch.2dedc5349140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413019#discussion_r2119535008
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
> @@ -235,6 +235,7 @@ stdenv.mkDerivation rec {
>      mainProgram = "vivaldi";
>      maintainers = with lib.maintainers; [
>        marcusramberg
> +      max06

Note that you need to add yourself in the maintainer list first

https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
