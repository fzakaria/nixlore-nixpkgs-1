From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Sat, 03 Jan 2026 20:17:59 +0000
Message-ID: <411517.rc2659129096@nixpkgs.nixlore.dev>
In-Reply-To: <411517.patch.7bbc4475d8ee@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev> <411517.patch.7bbc4475d8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#discussion_r2659129096
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
> @@ -51,21 +52,19 @@ let
> [...]
>      repo = "ocsigenserver";
> -    tag = version;
> -    hash = "sha256-T3bgPZpDO6plgebLJDBtBuR2eR/bN3o24UAUv1VwgtI=";
> +    rev = "0d3c74d71fbdf738d1e45a98814b7ebdd1efe6c1";
> +    hash = "sha256-KEHTw4cCPRJSE4SAnUFWzeoiEz8y9nUQFpaFiNxAsiU=";
>    };
>  
> -  patches = [ ./conduit.patch ];

Should the `conduit.patch` file be removed?
