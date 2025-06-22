From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyroveil: init at 0-unstable-2025-05-28
Date: Sun, 22 Jun 2025 18:40:53 +0000
Message-ID: <419051.rc2160427820@nixpkgs.nixlore.dev>
In-Reply-To: <419051.patch.53e30139537e@nixpkgs.nixlore.dev>
References: <419051@nixpkgs.nixlore.dev> <419051.patch.53e30139537e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419051#discussion_r2160427820
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroveil/package.nix b/pkgs/by-name/py/pyroveil/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  ninja,
> +  python3,
> +  makeWrapper,
> +}: stdenv.mkDerivation (final: {
> +  pname = "pyroveil";
> +  version = "e7d5a7fe3bfd6313509ad6d4cc5d7685c7b2098a";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
