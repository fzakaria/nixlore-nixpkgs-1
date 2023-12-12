From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: remove unused input, add a comment on dependency for root
Date: Tue, 12 Dec 2023 23:56:25 +0000
Message-ID: <273842.rc1424695699@nixpkgs.nixlore.dev>
In-Reply-To: <273842.patch.5e8235ea2804@nixpkgs.nixlore.dev>
References: <273842@nixpkgs.nixlore.dev> <273842.patch.5e8235ea2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273842#discussion_r1424695699
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
> @@ -79,7 +78,7 @@ stdenv.mkDerivation rec {
>      sqlite.dev
>      gsl
>      boost
> -    root
> +    root # provides cppyy

what is cppyy ?
