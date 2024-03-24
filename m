From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Sun, 24 Mar 2024 00:07:20 +0000
Message-ID: <290113.rc1536711312@nixpkgs.nixlore.dev>
In-Reply-To: <290113.rc1536697910@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.rc1536697910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1536711312
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +, pkg-config
> +, zlib
> +, openssl
> +, freetype
> +, fontconfig
> +, gcc
> +, expat
> +, cmake

i tried removing them but package wont build without gcc.
