From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tabby: v0.23.1 -> v0.24.0
Date: Thu, 13 Feb 2025 15:09:15 +0000
Message-ID: <381784.rc1954696577@nixpkgs.nixlore.dev>
In-Reply-To: <381784.patch.0080181fc63c@nixpkgs.nixlore.dev>
References: <381784@nixpkgs.nixlore.dev> <381784.patch.0080181fc63c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381784#discussion_r1954696577
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -181,15 +144,14 @@ rustPlatform.buildRustPackage {
>    postInstall = ''
>      # NOTE: Project contains a subproject for building llama-server
>      # But, we already have a derivation for this
> +    rm -f $out/bin/llama-server

pkgs/by-name/ta/tabby/package.nix:
	147: Trailing whitespace

1 errors found
Error: Process completed with exit code 123.
