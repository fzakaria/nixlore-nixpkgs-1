From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.packagesFromDirectoryRecursive: refactor
Date: Sun, 01 Dec 2024 00:39:28 +0000
Message-ID: <359941.rc1864683574@nixpkgs.nixlore.dev>
In-Reply-To: <359941.patch.51062357d64e@nixpkgs.nixlore.dev>
References: <359941@nixpkgs.nixlore.dev> <359941.patch.51062357d64e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359941#discussion_r1864683574
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -18,7 +18,10 @@ let
>      ;
>  
>    inherit (lib.filesystem)
> +    pathIsDirectory
> +    pathIsRegularFile
>      pathType
> +    packagesFromDirectoryRecursive

Is this line necessary?  I *think* `packagesFromDirectoryRecursive` is already in scope
