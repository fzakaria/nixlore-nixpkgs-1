From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ocamlPackages.nice_parser
Date: Mon, 17 Feb 2025 09:33:14 +0000
Message-ID: <382305.rc1957900821@nixpkgs.nixlore.dev>
In-Reply-To: <382305.rc1957648926@nixpkgs.nixlore.dev>
References: <382305@nixpkgs.nixlore.dev> <382305.rc1957648926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382305#discussion_r1957900821
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/nice_parser/default.nix b/pkgs/development/ocaml-modules/nice_parser/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    menhir
> +    ppx_jane
> +    base
> +    stdio
> +    odoc

Oh, indeed! I was being misguided by the [opam file](https://raw.githubusercontent.com/smolkaj/nice-parser/refs/tags/1.0.0/nice_parser.opam).
