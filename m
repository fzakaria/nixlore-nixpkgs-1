From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slade, sladeUnstable: Fix and update
Date: Sun, 08 Dec 2024 16:44:13 +0000
Message-ID: <322061.rc1874950690@nixpkgs.nixlore.dev>
In-Reply-To: <322061.rc1874941262@nixpkgs.nixlore.dev>
References: <322061@nixpkgs.nixlore.dev> <322061.rc1874941262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322061#discussion_r1874950690
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/slade/default.nix b/pkgs/games/doom-ports/slade/default.nix
> @@ -71,7 +65,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Doom editor";
>      homepage = "http://slade.mancubus.net/";
> -    license = licenses.gpl2Plus;
> +    license = licenses.gpl2Only;

I made that change because of this commit: https://github.com/sirjuddington/SLADE/commit/d4692100bccc641c874f0398f0771ae19115f443
