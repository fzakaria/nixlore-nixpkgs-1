From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frozen-bubble: fix build
Date: Sun, 03 Nov 2024 09:39:45 +0000
Message-ID: <353296.rc1826941238@nixpkgs.nixlore.dev>
In-Reply-To: <353296.patch.a3f2813995db@nixpkgs.nixlore.dev>
References: <353296@nixpkgs.nixlore.dev> <353296.patch.a3f2813995db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353296#discussion_r1826941238
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frozen-bubble/package.nix b/pkgs/by-name/fr/frozen-bubble/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://cpan/authors/id/K/KT/KTHAKORE/Games-FrozenBubble-2.212.tar.gz";
> +    hash = "sha256-ch4E/2nFIzBgZWv79AAqoa6t2WyVNR8MV7uFtto1owU=";
> +  };
> +  patches = [
> +    ./fix-compilation.patch
> +    (fetchpatch {
> +      # https://github.com/kthakore/frozen-bubble/pull/8*2

```suggestion
      # https://github.com/kthakore/frozen-bubble/pull/82
```
