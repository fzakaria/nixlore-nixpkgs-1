From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Thu, 14 Dec 2023 21:34:50 +0000
Message-ID: <270537.rc1427318709@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1421846411@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1421846411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1427318709
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> +
> +    In particular:
> +    - `.nix` files are returned with the `.nix` extension removed.
> +    - Other files are ignored.
> +    - If a directory contains a `package.nix`, the directory name is used as
> +      the package name.
> +    - Otherwise, directories are recursively traversed.
> +

Actually I managed to make it work rather nicely. PTAL
