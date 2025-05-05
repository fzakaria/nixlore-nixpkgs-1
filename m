From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Mon, 05 May 2025 22:14:41 +0000
Message-ID: <395892.rc2074274250@nixpkgs.nixlore.dev>
In-Reply-To: <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev> <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#discussion_r2074274250
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "luau-lsp";
> +  version = "1.44.1";

1.45.0 is now released!
