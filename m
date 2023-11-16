From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] liquidsoap: 2.1.4 -> 2.2.2, update dependencies, clean up
Date: Thu, 16 Nov 2023 14:48:41 +0000
Message-ID: <267817.rc1395832535@nixpkgs.nixlore.dev>
In-Reply-To: <267817.patch.6253b5cd4ec5@nixpkgs.nixlore.dev>
References: <267817@nixpkgs.nixlore.dev> <267817.patch.6253b5cd4ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267817#discussion_r1395832535
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cry/default.nix b/pkgs/development/ocaml-modules/cry/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildDunePackage rec {
>    pname = "cry";
> -  version = "0.6.7";
> +  version = "1.0.1";

```suggestion

    minimalOCamlVersion = "4.12";
```
