From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owi: init at 0.2-unstable-2025-05-05
Date: Fri, 13 Jun 2025 20:18:13 +0000
Message-ID: <414133.rc2146025421@nixpkgs.nixlore.dev>
In-Reply-To: <414133@nixpkgs.nixlore.dev>
References: <414133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414133#discussion_r2146025421
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/smtml/default.nix b/pkgs/development/ocaml-modules/smtml/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    cmdliner
> +    dolmen_type
> +    fpath
> +    hc
> +    menhir
> +    menhirLib
> +    ocaml_intrinsics
> +    ocaml_intrinsics_kernel

```suggestion
```

This library is not (directly) needed.
