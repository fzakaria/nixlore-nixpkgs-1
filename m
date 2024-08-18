From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Sun, 18 Aug 2024 15:45:32 +0000
Message-ID: <324018.rc1721006324@nixpkgs.nixlore.dev>
In-Reply-To: <324018@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1721006324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omniorb/default.nix b/pkgs/development/tools/omniorb/default.nix
> @@ -16,24 +16,24 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ python3 ];
> +  buildInputs = [ python3Packages.python ];

You can use python3.pkgs here to keep the diff smaller.
