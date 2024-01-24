From: "Sixstring982" <Sixstring982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.middleware: init at 0.0.1
Date: Wed, 24 Jan 2024 02:07:23 +0000
Message-ID: <283334.rc1464211539@nixpkgs.nixlore.dev>
In-Reply-To: <283334.rc1464200323@nixpkgs.nixlore.dev>
References: <283334@nixpkgs.nixlore.dev> <283334.rc1464200323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283334#discussion_r1464211539
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/middleware/default.nix b/pkgs/development/ocaml-modules/middleware/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "middleware";
> +  version = "0.0.1";
> +
> +  minimalOCamlVersion = "4.14.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/skolemlabs/middleware/releases/download/${version}/${pname}-${version}.tbz";
> +    hash = "sha256-nkINT+Fe9pDUgS8/u8hhqA8MJdCsHbzxVewTyvv6F8k=";

Good catch!

I guess the hash changed somehow -- I think I ended up re-publishing this release.

I've updated the hash. Should be good to go!
