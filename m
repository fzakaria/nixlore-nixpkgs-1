From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.bigstringaf: 0.9.0 -> 0.10.0
Date: Sat, 07 Jun 2025 07:15:34 +0000
Message-ID: <373638.rc2133530807@nixpkgs.nixlore.dev>
In-Reply-To: <373638.rc1959025413@nixpkgs.nixlore.dev>
References: <373638@nixpkgs.nixlore.dev> <373638.rc1959025413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373638#discussion_r2133530807
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bigstringaf/default.nix b/pkgs/development/ocaml-modules/bigstringaf/default.nix
> @@ -4,28 +4,44 @@
> [...]
>  
>  buildDunePackage rec {
>    pname = "bigstringaf";
> -  version = "0.9.0";
> +  version = "0.10.0";
>  
>    minimalOCamlVersion = "4.08";
>    duneVersion = "3";

Sorry for the late reply, and thank you for pointing it out! I fixed it.
