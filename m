From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guile-lsp-server: init at 0.4.7 + deps
Date: Thu, 24 Apr 2025 08:42:04 +0000
Message-ID: <400634.rc2057867858@nixpkgs.nixlore.dev>
In-Reply-To: <400634.rc2055508595@nixpkgs.nixlore.dev>
References: <400634@nixpkgs.nixlore.dev> <400634.rc2055508595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400634#discussion_r2057867858
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-srfi-180/package.nix b/pkgs/by-name/gu/guile-srfi-180/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  stdenv,
> +  fetchFromGitea,
> +  guile,
> +  guile-irregex,
> +}:
> +stdenv.mkDerivation {
> +  pname = "guile-srfi-180";
> +  version = "unstable-2023-06-04";

Thanks, fixed
