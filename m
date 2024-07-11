From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.get-activity: init at 2.0.1
Date: Thu, 11 Jul 2024 14:14:11 +0000
Message-ID: <326265.rc1674092269@nixpkgs.nixlore.dev>
In-Reply-To: <326265.rc1674077477@nixpkgs.nixlore.dev>
References: <326265@nixpkgs.nixlore.dev> <326265.rc1674077477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326265#discussion_r1674092269
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/get-activity/lib.nix b/pkgs/development/ocaml-modules/get-activity/lib.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [ ppx_expect alcotest ];
> +
> +  propagatedBuildInputs = [
> +    astring
> +    curly
> +    fmt
> +    logs
> +    ppx_yojson_conv

Reading the `META` file:

> cat /nix/store/…-ocaml5.1.1-get-activity-lib-2.0.1/lib/ocaml/5.1.1/site-lib/get-activity-lib/META
description = ""
requires = "astring curly fmt logs ppx_yojson_conv_lib yojson"
