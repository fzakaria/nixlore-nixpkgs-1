From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Fri, 17 May 2024 12:31:31 +0000
Message-ID: <310112.rc1604920117@nixpkgs.nixlore.dev>
In-Reply-To: <310112.patch.b0661e6cf000@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev> <310112.patch.b0661e6cf000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#discussion_r1604920117
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mad/default.nix b/pkgs/development/ocaml-modules/mad/default.nix
> @@ -2,13 +2,13 @@
>  
>  buildDunePackage rec {
>    pname = "mad";
> -  version = "0.5.2";
> +  version = "0.5.3";

```suggestion
  version = "0.5.3";

  minimalOCamlVersion = "4.06";
```
