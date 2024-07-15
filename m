From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NWJS OSX ARM cpu support
Date: Mon, 15 Jul 2024 21:38:04 +0000
Message-ID: <327195.rc1678425320@nixpkgs.nixlore.dev>
In-Reply-To: <327195.patch.6b7b293477bc@nixpkgs.nixlore.dev>
References: <327195@nixpkgs.nixlore.dev> <327195.patch.6b7b293477bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327195#discussion_r1678425320
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,146 +1,169 @@
> [...]
>      extraOutputsToInstall = [ "lib" "out" ];
>    };
>  
>    version = "0.89.0";
>  in
> -stdenv.mkDerivation {
> -  pname = "nwjs";
> -  inherit version;

Please remove this changed cause by formatting.
