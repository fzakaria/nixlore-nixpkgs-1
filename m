From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.siphash24: init at 1.7
Date: Sun, 02 Mar 2025 18:54:12 +0000
Message-ID: <386440.rc1976692341@nixpkgs.nixlore.dev>
In-Reply-To: <386440@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440#discussion_r1976692341
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcsiphash/package.nix b/pkgs/by-name/li/libcsiphash/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pkgs,
> +  pkg-config,
> +  ninja,
> +  libcstdaux,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libcsiphash";

Should be `c-siphash`
