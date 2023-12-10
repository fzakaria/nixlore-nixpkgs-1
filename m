From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Sun, 10 Dec 2023 23:57:09 +0000
Message-ID: <270537.rc1421843744@nixpkgs.nixlore.dev>
In-Reply-To: <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.patch.090b929b8ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1421843744
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> -    if type == "directory" then
> -      lib.filesystem.listFilesRecursive (dir + "/${name}")
> -    else
> -      dir + "/${name}"
> +      if type == "directory" then
> +        lib.filesystem.listFilesRecursive (dir + "/${name}")
> +      else
> +        dir + "/${name}"

Some more accidental reformatting
