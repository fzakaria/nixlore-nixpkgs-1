From: "pladypus" <pladypus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sdras.night-owl: init 2.0.1
Date: Fri, 21 Jun 2024 23:10:37 +0000
Message-ID: <320649.rc1649489767@nixpkgs.nixlore.dev>
In-Reply-To: <320649.rc1643609473@nixpkgs.nixlore.dev>
References: <320649@nixpkgs.nixlore.dev> <320649.rc1643609473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320649#discussion_r1649489767
X-GitHub-Login: pladypus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1,21 +1,21 @@
> [...]
> +, llvmPackages_14
> +, moreutils
> +, protobuf
> +, python3Packages
> +, stdenv
> +, vscode-utils
> +, zlib
> +,

I've updated my config to use the correct formatter.
