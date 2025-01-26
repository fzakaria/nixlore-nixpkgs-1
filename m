From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Sun, 26 Jan 2025 20:45:36 +0000
Message-ID: <376386.rc1929869269@nixpkgs.nixlore.dev>
In-Reply-To: <376386.rc1929867337@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.rc1929867337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1929869269
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nupd/default.nix b/pkgs/development/python-modules/nupd/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  dependencies = [
> +    aiohttp
> +    attrs
> +    frozendict
> +    inject
> +    loguru
> +    nbdb
> +    nix-prefetch-git

Oh, you are right. I hope `buildInputs` is the right attribute for it
