From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Wed, 23 Apr 2025 18:55:09 +0000
Message-ID: <397611.rc2056708539@nixpkgs.nixlore.dev>
In-Reply-To: <397611.patch.5c40143e100d@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev> <397611.patch.5c40143e100d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#discussion_r2056708539
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -105,28 +110,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ++ lib.optionals enablePython [
> +      # (python3.withPackages (
> +      #   p: with p; [
> +      #     pip
> +      #     setuptools
> +      #     wheel
> +      #   ]
> +      # ))

Shouldn't you remove this?
