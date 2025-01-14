From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.asn1-combinators: 0.3.1 -> 0.3.2
Date: Tue, 14 Jan 2025 15:37:08 +0000
Message-ID: <373485.rc1915068693@nixpkgs.nixlore.dev>
In-Reply-To: <373485.rc1915011702@nixpkgs.nixlore.dev>
References: <373485@nixpkgs.nixlore.dev> <373485.rc1915011702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373485#discussion_r1915068693
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/asn1-combinators/default.nix b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
> @@ -1,31 +1,38 @@
> [...]
>    pname = "asn1-combinators";
> -  version = "0.3.1";
> +  version = "0.3.2";
>  
> -  src = fetchurl {
> -    url = "https://github.com/mirleft/ocaml-asn1-combinators/releases/download/v${version}/asn1-combinators-${version}.tbz";
> -    hash = "sha256-+imExupuHhxP4gM/AWWvYRljwkAM4roFEAS3ffxVfE4=";
> +  src = fetchFromGitHub {

They don’t. The released artifact includes correct version information

~~~
$ ocamlfind list
asn1-combinators    (version: 0.3.2)
[…]
~~~
