From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.eio:_0.12_=E2=86=92_0.13?=
Date: Thu, 02 Nov 2023 20:32:57 +0000
Message-ID: <265029.rc1380742421@nixpkgs.nixlore.dev>
In-Reply-To: <265029.patch.9c905d311da9@nixpkgs.nixlore.dev>
References: <265029@nixpkgs.nixlore.dev> <265029.patch.9c905d311da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265029#discussion_r1380742421
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/eio/default.nix b/pkgs/development/ocaml-modules/eio/default.nix
> @@ -18,14 +18,14 @@
>  
>  buildDunePackage rec {
>    pname = "eio";
> -  version = "0.12";
> +  version = "0.13";
>  
>    minimalOCamlVersion = "5.0";
>    duneVersion = "3";

```suggestion
```

This line may be dropped.
