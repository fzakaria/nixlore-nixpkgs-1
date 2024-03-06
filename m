From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.curly: 0.2.0 -> 0.3.0
Date: Wed, 06 Mar 2024 21:02:45 +0000
Message-ID: <291097.rc1515150281@nixpkgs.nixlore.dev>
In-Reply-To: <291097.patch.16a69523f772@nixpkgs.nixlore.dev>
References: <291097@nixpkgs.nixlore.dev> <291097.patch.16a69523f772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291097#discussion_r1515150281
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/curly/default.nix b/pkgs/development/ocaml-modules/curly/default.nix
> @@ -4,15 +4,15 @@
>  
>  buildDunePackage rec {
>    pname = "curly";
> -  version = "0.2.0";
> +  version = "0.3.0";
>  
>    minimalOCamlVersion = "4.02";

```suggestion
  minimalOCamlVersion = "4.03";
```
