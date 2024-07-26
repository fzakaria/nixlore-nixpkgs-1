From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Fri, 26 Jul 2024 17:13:43 +0000
Message-ID: <311459.rc1693367391@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#discussion_r1693367391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/nixpkgs-manual/lib-function-locations.nix b/pkgs/data/documentation/nixpkgs-manual/lib-function-locations.nix
> @@ -2,80 +2,100 @@
> [...]
> +    concatMap
> +    concatStringsSep
> +    filter
> +    flatten
> +    isAttrs
> +    length
> +    listToAttrs
> +    map

map is just available without builtins or lib, we don't need to take it from lib.
