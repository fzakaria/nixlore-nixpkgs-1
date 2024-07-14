From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Sun, 14 Jul 2024 17:24:53 +0000
Message-ID: <295107.rc1677174038@nixpkgs.nixlore.dev>
In-Reply-To: <295107.rc1676834746@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.rc1676834746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1677174038
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  pkg-config,
> +  sophus,
> +  tbb,
> +  nix-update-script
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "basalt-monado";
> +  version = "release-673cc5c6";

The problem with `673cc5c6` is that it is ambiguous: is it a commit or a tag? At least, `release-673cc5c6` is clearly a tag that points to commit `673cc5c6`.

Also, I just submitted a PR to relax the verion digit requirement. See https://github.com/NixOS/nixpkgs/pull/327160
