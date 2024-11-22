From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-init: refactor with nixfmt-rfc-style, passthru.tests.version and removing darwin sdk
Date: Fri, 22 Nov 2024 13:24:29 +0000
Message-ID: <356985.rc1853910801@nixpkgs.nixlore.dev>
In-Reply-To: <356985.patch.ee2d6d1ea425@nixpkgs.nixlore.dev>
References: <356985@nixpkgs.nixlore.dev> <356985.patch.ee2d6d1ea425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356985#discussion_r1853910801
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
> @@ -1,20 +1,23 @@
> [...]
> +  pkg-config,
> +  bzip2,
> +  libgit2,
> +  openssl,
> +  zlib,
> +  zstd,
> +  stdenv,
> +  darwin,

Ah sorry and you can remove this as well now that it isn't used below.
```suggestion
```
