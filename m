From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.packagesFromDirectoryRecursive: Improved documentation
Date: Sat, 30 Nov 2024 10:09:36 +0000
Message-ID: <359898.rc1864196859@nixpkgs.nixlore.dev>
In-Reply-To: <359898.patch.25bdcd51e86e@nixpkgs.nixlore.dev>
References: <359898@nixpkgs.nixlore.dev> <359898.patch.25bdcd51e86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359898#discussion_r1864196859
X-GitHub-Login: hsjobeki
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

Can you make up better directory and file names. Maybe just copy a simple real world example. I find those names a bit confusing.
