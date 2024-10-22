From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Fix indentation in strings
Date: Tue, 22 Oct 2024 18:02:24 +0000
Message-ID: <350296.rc1811165173@nixpkgs.nixlore.dev>
In-Reply-To: <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
References: <350296@nixpkgs.nixlore.dev> <350296.patch.68927918d0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350296#discussion_r1811165173
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bigloo/default.nix b/pkgs/development/compilers/bigloo/default.nix
> @@ -24,9 +24,10 @@ stdenv.mkDerivation rec {
>      # For libuv on darwin
>      lib.optionalString stdenv.hostPlatform.isDarwin ''
>        export LIBTOOLIZE=libtoolize
> -    '' +
> +    ''
>      # Help libgc's configure.

While at it, might be better to place it closer to the thing it refers to inside the string, so that it does not get lost.

```suggestion
```
