From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nekoray: fix TUN functionality
Date: Tue, 27 May 2025 09:15:59 +0000
Message-ID: <410840.rc2108675757@nixpkgs.nixlore.dev>
In-Reply-To: <410840.patch.9b5b98b1831d@nixpkgs.nixlore.dev>
References: <410840@nixpkgs.nixlore.dev> <410840.patch.9b5b98b1831d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410840#discussion_r2108675757
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
> @@ -124,7 +134,10 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/Mahdi-zarei/nekoray";
>      license = lib.licenses.gpl3Plus;
>      mainProgram = "nekoray";
> -    maintainers = with lib.maintainers; [ tomasajt ];
> +    maintainers = with lib.maintainers; [
> +      tomasajt
> +      aleksana

Thanks :)
