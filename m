From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifeograph: 2.0.3 -> 3.0.1
Date: Sun, 04 May 2025 09:41:08 +0000
Message-ID: <404068.rc2072570428@nixpkgs.nixlore.dev>
In-Reply-To: <404068.patch.0f712d384a10@nixpkgs.nixlore.dev>
References: <404068@nixpkgs.nixlore.dev> <404068.patch.0f712d384a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404068#discussion_r2072570428
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
> @@ -34,21 +35,22 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace $out/share/applications/net.sourceforge.Lifeograph.desktop \
> -      --replace "Exec=" "Exec=$out/bin/"
> +      --replace-fail "Exec=" "Exec=$out/bin/"
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://lifeograph.sourceforge.net/wiki/Main_Page";

homepage isn't accessible now
