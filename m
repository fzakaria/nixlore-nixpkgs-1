From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks-epsilon: 15.5.0 -> 22.2.0
Date: Fri, 12 Apr 2024 16:11:08 +0000
Message-ID: <291454.rc1562783212@nixpkgs.nixlore.dev>
In-Reply-To: <291454.rc1560490001@nixpkgs.nixlore.dev>
References: <291454@nixpkgs.nixlore.dev> <291454.rc1560490001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291454#discussion_r1562783212
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/numworks-epsilon/default.nix b/pkgs/applications/science/math/numworks-epsilon/default.nix
> @@ -31,17 +32,18 @@ stdenv.mkDerivation rec {
> [...]
> -    # which causes it to not build with nix
> -    ./0001-ion-linux-makerules.patch
> -  ];
> +  # patches = [
> +  #   # Remove make rule Introduced in cba596dde7
> +  #   # which causes it to not build with nix
> +  #   ./0001-ion-linux-makerules.patch
> +  # ];

You're right, forgot to remove it
