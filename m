From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsmartcontrol: 1.1.4 -> 2.0.2
Date: Fri, 09 May 2025 06:46:37 +0000
Message-ID: <402821.rc2081040121@nixpkgs.nixlore.dev>
In-Reply-To: <402821.patch.8251ed86d1a3@nixpkgs.nixlore.dev>
References: <402821@nixpkgs.nixlore.dev> <402821.patch.8251ed86d1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402821#discussion_r2081040121
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsmartcontrol/package.nix b/pkgs/by-name/gs/gsmartcontrol/package.nix
> @@ -60,9 +58,9 @@ stdenv.mkDerivation rec {
> [...]
>        as well as run various tests on it.
>      '';
> -    homepage = "https://gsmartcontrol.shaduri.dev/";
> +    homepage = "https://gsmartcontrol.shaduri.dev";
>      license = lib.licenses.gpl2Plus;
>      maintainers = with lib.maintainers; [ qknight ];
> -    platforms = with lib.platforms; linux;
> +    platforms = lib.platforms.linux;

No mainProgram ?
