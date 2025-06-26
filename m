From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: init at 0.7.0
Date: Thu, 26 Jun 2025 15:12:29 +0000
Message-ID: <418547.rc2169309002@nixpkgs.nixlore.dev>
In-Reply-To: <418547.patch.56248dcf3b66@nixpkgs.nixlore.dev>
References: <418547@nixpkgs.nixlore.dev> <418547.patch.56248dcf3b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418547#discussion_r2169309002
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  menhir,
> +  bos,
> +  cmdliner,
> +  dolmen_type,
> +  fpath,
> +  hc,
> +  menhirLib,
> +  ocaml_intrinsics,

```suggestion
  ocaml_intrinsics ? null,
```

This fixes evaluation for legacy versions of OCaml.
