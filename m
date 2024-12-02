From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Mon, 02 Dec 2024 16:23:55 +0000
Message-ID: <359898.rc1866158412@nixpkgs.nixlore.dev>
In-Reply-To: <359898.rc1866145491@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev> <359898.rc1866145491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#discussion_r1866158412
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,53 +306,78 @@ in
> [...]
> +    ```
>  
> -      : The directory to read package files from
> +    # Inputs
>  
> -        Type: `Path`
> +    `callPackage`
> +    : The function used to convert a nix file's path, into a leaf of the attrset.

Thanks, this is indeed better  :+1:
