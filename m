From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-bootstrap: cmake and zip should be propagatedNativeBuildInputs
Date: Mon, 02 Dec 2024 22:56:33 +0000
Message-ID: <359822.rc1866738627@nixpkgs.nixlore.dev>
In-Reply-To: <359822.rc1863321609@nixpkgs.nixlore.dev>
References: <359822@nixpkgs.nixlore.dev> <359822.rc1863321609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359822#discussion_r1866738627
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
> @@ -16,7 +16,7 @@ luarocks_bootstrap.overrideAttrs (old: {
>      hash = "sha256-hsjv+jlLsoIDM4gB/0mFeoVu1YZ1I9ELDALLTEnlCF0=";
>    };
>  
> -  propagatedBuildInputs = old.propagatedBuildInputs ++ [
> +  propagatedNativeBuildInputs = old.propagatedNativeBuildInputs ++ [

they should just be in the wrapper. proabaly for me to fix though.
