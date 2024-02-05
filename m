From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.domain-local-await:_1.0.0_?= =?utf-8?q?=E2=86=92_1.0.1?=
Date: Mon, 05 Feb 2024 07:15:37 +0000
Message-ID: <286139.rc1477751252@nixpkgs.nixlore.dev>
In-Reply-To: <286139.patch.92c8efafc2c7@nixpkgs.nixlore.dev>
References: <286139@nixpkgs.nixlore.dev> <286139.patch.92c8efafc2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286139#discussion_r1477751252
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/domain-local-await/default.nix b/pkgs/development/ocaml-modules/domain-local-await/default.nix
> @@ -2,20 +2,21 @@
> [...]
>  
>  buildDunePackage rec {
>    pname = "domain-local-await";
> -  version = "1.0.0";
> +  version = "1.0.1";
>  
>    minimalOCamlVersion = "5.0";
>    duneVersion = "3";

```suggestion
```

This redundant line may be dropped.
