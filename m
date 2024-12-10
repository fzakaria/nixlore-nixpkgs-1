From: "Jonas-Finkler" <Jonas-Finkler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiji: add wrapGAppsHook
Date: Tue, 10 Dec 2024 13:20:17 +0000
Message-ID: <363577.rc1878083379@nixpkgs.nixlore.dev>
In-Reply-To: <363577.rc1878009267@nixpkgs.nixlore.dev>
References: <363577@nixpkgs.nixlore.dev> <363577.rc1878009267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363577#discussion_r1878083379
X-GitHub-Login: Jonas-Finkler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fiji/package.nix b/pkgs/by-name/fi/fiji/package.nix
> @@ -21,7 +22,14 @@ stdenv.mkDerivation rec {
>  
>    dontBuild = true;
>  
> -  nativeBuildInputs = [ autoPatchelfHook makeWrapper copyDesktopItems unzip ];
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    wrapGAppsHook3

Thanks! I changed it as suggested.
