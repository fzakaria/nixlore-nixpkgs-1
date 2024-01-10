From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 3.4.1 -> cd04b35
Date: Wed, 10 Jan 2024 23:34:38 +0000
Message-ID: <280140.rc1448107420@nixpkgs.nixlore.dev>
In-Reply-To: <280140.rc1448106898@nixpkgs.nixlore.dev>
References: <280140@nixpkgs.nixlore.dev> <280140.rc1448106898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280140#discussion_r1448107420
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoModule rec {
>    pname = "git-lfs";
> -  version = "3.4.1";
> +  version = "cd04b35";

Also please add a comment as to why we are not using a tagged release
```suggestion
  # Inclues git compatibility fixes which are in master, but no official release
  version = "cd04b35";
```
