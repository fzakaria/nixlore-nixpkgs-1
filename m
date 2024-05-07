From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Tue, 07 May 2024 21:42:51 +0000
Message-ID: <309100.rc1593138748@nixpkgs.nixlore.dev>
In-Reply-To: <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.patch.21c7157f9092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1593138748
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +, stdenvNoCC
> +, jq
> +, moreutils
> +, nodePackages
> +, cacert
> +}:
> +
> +stdenv.mkDerivation rec {

Recursion should be avoided by replacing it with `finalAttrs`.
