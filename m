From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Mon, 02 Dec 2024 19:54:54 +0000
Message-ID: <270537.rc1866526452@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1414699234@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1414699234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1866526452
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -154,4 +166,162 @@ in
> [...]
> +    Type:
> +      packagesFromDirectory :: (Path -> AttrSet -> Package) -> Path -> AttrSet
> +  */
> +  packagesFromDirectory =
> +    # `pkgs.callPackage`
> +    callPackage:
> +    # The directory to read package files from
> +    directory:

+1 for dropping `...`!
