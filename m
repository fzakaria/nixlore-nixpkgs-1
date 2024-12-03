From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Tue, 03 Dec 2024 00:29:18 +0000
Message-ID: <359898.rc1866803026@nixpkgs.nixlore.dev>
In-Reply-To: <359898.patch.25bdcd51e86e@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev> <359898.patch.25bdcd51e86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#discussion_r1866803026
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,53 +306,78 @@ in
> [...]
> -
> -        Type: `Path -> AttrSet -> a`
> +    # Type
>  
> -      `directory`
> +    ```
> +    packagesFromDirectoryRecursive :: {
> +      callPackage :: Path -> {} -> a,

What does `{}` mean?
