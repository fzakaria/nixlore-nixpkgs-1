From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.wasm_of_ocaml-compiler: init at 6.0.1
Date: Mon, 24 Feb 2025 15:34:38 +0000
Message-ID: <384029.rc1967888397@nixpkgs.nixlore.dev>
In-Reply-To: <384029.rc1967869089@nixpkgs.nixlore.dev>
References: <384029@nixpkgs.nixlore.dev> <384029.rc1967869089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384029#discussion_r1967888397
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  buildInputs = [
> +    cmdliner
> +    ppxlib
> +  ];
> +
> +  propagatedBuildInputs = [
> +    js_of_ocaml

This is the opposite: only `js_of_ocaml-compiler` is needed, `js_of_ocaml` brings in both.
