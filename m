From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 14:00:08 +0000
Message-ID: <402019.rc2197829347@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.4d51025664ad@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.4d51025664ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197829347
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanorpc/package.nix b/pkgs/by-name/na/nanorpc/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cmake,
> +  boost186,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "nanorpc";
> +  version = "1.1.0-unstable-2021-04-29";

The actual nanorpc package should probably be upstream's, since it now supports up to C++17 instead of C++14:

https://github.com/luxonis/nanorpc/compare/master..eb363c7004580d711f88ee1785d87ae6fc469220
