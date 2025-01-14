From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.owl: re-enable tests
Date: Tue, 14 Jan 2025 13:51:39 +0000
Message-ID: <368409.rc1914849102@nixpkgs.nixlore.dev>
In-Reply-To: <368409.patch.eb03a25d8eac@nixpkgs.nixlore.dev>
References: <368409@nixpkgs.nixlore.dev> <368409.patch.eb03a25d8eac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368409#discussion_r1914849102
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/owl/default.nix b/pkgs/development/ocaml-modules/owl/default.nix
> @@ -26,7 +27,6 @@ buildDunePackage rec {
>      npy
>    ];
>  
> -  doCheck = false;
> +  doCheck = stdenv.hostPlatform.isLinux;
>    # Tests fail with Clang: https://github.com/owlbarn/owl/issues/462

This issue was also closed, though it is not clear to me if it was resolved.
