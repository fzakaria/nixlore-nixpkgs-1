From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyroveil: init at 0-unstable-2025-05-28
Date: Mon, 23 Jun 2025 19:01:29 +0000
Message-ID: <419051.rc2162346379@nixpkgs.nixlore.dev>
In-Reply-To: <419051.rc2160427820@nixpkgs.nixlore.dev>
References: <419051@nixpkgs.nixlore.dev> <419051.rc2160427820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419051#discussion_r2162346379
X-GitHub-Login: ein-shved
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

Thank you!
