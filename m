From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Fri, 17 May 2024 11:31:54 +0000
Message-ID: <310112.rc1604830127@nixpkgs.nixlore.dev>
In-Reply-To: <310112.patch.73ce3ad53cb3@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev> <310112.patch.73ce3ad53cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#discussion_r1604830127
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lastfm/default.nix b/pkgs/development/ocaml-modules/lastfm/default.nix
> @@ -3,25 +3,25 @@
> [...]
>  }:
>  
>  buildDunePackage rec {
>    pname = "lastfm";
> -  version = "0.3.3";
> -
> -  useDune2 = true;
> +  version = "0.3.4";

```suggestion
  version = "0.3.4";

  minimalOCamlVersion = "4.08";
```
