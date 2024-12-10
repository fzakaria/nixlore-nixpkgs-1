From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multipass: 1.14.0 -> 1.15.0
Date: Tue, 10 Dec 2024 15:18:41 +0000
Message-ID: <363626.rc1878298181@nixpkgs.nixlore.dev>
In-Reply-To: <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
References: <363626@nixpkgs.nixlore.dev> <363626.patch.e5fd403ad011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363626#discussion_r1878298181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multipass/multipassd.nix b/pkgs/by-name/mu/multipass/multipassd.nix
> @@ -118,27 +107,27 @@ stdenv.mkDerivation {
> [...]
> -  # We'll build the flutter application seperately using buildFlutterApplication
> +  # We'll build the flutter application separately using buildFlutterApplication
>    cmakeFlags = [ "-DMULTIPASS_ENABLE_FLUTTER_GUI=false" ];
>  
>    buildInputs = [
>      gtest
> +    kdePackages.qtbase
> +    kdePackages.qtwayland

I don't think that is intended to be used like that. Please stay to the things under qt
