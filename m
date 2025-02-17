From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ocamlPackages.nice_parser
Date: Mon, 17 Feb 2025 09:33:29 +0000
Message-ID: <382305.rc1957901172@nixpkgs.nixlore.dev>
In-Reply-To: <382305.rc1957649283@nixpkgs.nixlore.dev>
References: <382305@nixpkgs.nixlore.dev> <382305.rc1957649283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382305#discussion_r1957901172
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/nice_parser/default.nix b/pkgs/development/ocaml-modules/nice_parser/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  stdio,
> +  odoc,
> +}:
> +
> +buildDunePackage rec {
> +  pname = "nice_parser";
> +  version = "1.0.0";
> +  minimalOCamlVersion = "4.05";

Got it!
