From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elisp-ffi: clean
Date: Wed, 17 Jul 2024 15:42:05 +0000
Message-ID: <327942.rc1681281251@nixpkgs.nixlore.dev>
In-Reply-To: <327942.patch.d4dca99880ec@nixpkgs.nixlore.dev>
References: <327942@nixpkgs.nixlore.dev> <327942.patch.d4dca99880ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327942#discussion_r1681281251
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
> @@ -28,20 +24,16 @@ in melpaBuild {
> [...]
> -        values on to Emacs.
> -      '';
> +      This library provides an FFI for Emacs Lisp so that Emacs
> +      programs can invoke functions in native libraries. It works by
> +      driving a subprocess to do the heavy lifting, passing result
> +      values on to Emacs.
> +    '';
>      license = lib.licenses.publicDomain;

```suggestion
    license = lib.licenses.unlicense;
```

Since we have `unlicense` in licenses set, and the package itself says it is unlicense'd.
