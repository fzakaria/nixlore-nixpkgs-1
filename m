From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.bitwuzla-cxx: 0.6.1 -> 0.8.0
Date: Tue, 10 Jun 2025 05:00:22 +0000
Message-ID: <414671.rc2136912549@nixpkgs.nixlore.dev>
In-Reply-To: <414671.patch.a98453f8f3b8@nixpkgs.nixlore.dev>
References: <414671@nixpkgs.nixlore.dev> <414671.patch.a98453f8f3b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414671#discussion_r2136912549
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix b/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
> @@ -5,25 +5,26 @@
>    zarith,
>  }:
>  
> -let
> -  version = "0.6.1";
> -in
> -

Why did you change this? If you leave it out, there will be no need to make the argument to `buildDunePackage` recursive.
