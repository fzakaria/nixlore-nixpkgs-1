From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.capnp: init at 3.6.0
Date: Fri, 02 Feb 2024 20:24:29 +0000
Message-ID: <285652.rc1476693533@nixpkgs.nixlore.dev>
In-Reply-To: <285652.patch.16d31d346c8d@nixpkgs.nixlore.dev>
References: <285652@nixpkgs.nixlore.dev> <285652.patch.16d31d346c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285652#discussion_r1476693533
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1608,6 +1610,8 @@ let
>  
>      resource-pooling = callPackage ../development/ocaml-modules/resource-pooling { };
>  
> +    res = callPackage ../development/ocaml-modules/res { };
> +

Please mind the alphabetical order.
