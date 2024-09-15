From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-cli: update submodule version; disable aarch64-darwin
Date: Sun, 15 Sep 2024 07:20:11 +0000
Message-ID: <341980.rc1759982742@nixpkgs.nixlore.dev>
In-Reply-To: <341980.rc1759979790@nixpkgs.nixlore.dev>
References: <341980@nixpkgs.nixlore.dev> <341980.rc1759979790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341980#discussion_r1759982742
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero-cli/default.nix b/pkgs/applications/blockchains/monero-cli/default.nix
> @@ -112,14 +109,24 @@ stdenv.mkDerivation rec {
>        "-DCMAKE_CXX_FLAGS=-fpermissive"
>      ];
>  
> -  outputs = [ "out" "source" ];
> +  outputs = [

Ok. I don't mind changing it back, but why not go with what nixfmt does? Then you don't have to explain it to anyone else just following the contribution guidelines...
