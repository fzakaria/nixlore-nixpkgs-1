From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Sat, 30 Nov 2024 20:48:57 +0000
Message-ID: <359898.rc1864519186@nixpkgs.nixlore.dev>
In-Reply-To: <359898.rc1864196859@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev> <359898.rc1864196859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#discussion_r1864519186
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,52 +306,65 @@ in
> [...]
> +        inherit (self) callPackage;
>          directory = ./my-packages;
>        }
>      )
>      => { ... }
>      ```
>  
> +    Here, if `directory` contains `awoo.nix` and `owo/uwu.nix`, with the latter expecting `{ awoo }` as a parameter,

The other examples use `a`, `b`, etc. Would that be better?
