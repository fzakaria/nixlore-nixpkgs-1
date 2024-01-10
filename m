From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: 3.4.1 -> cd04b35
Date: Wed, 10 Jan 2024 23:33:40 +0000
Message-ID: <280140.rc1448106898@nixpkgs.nixlore.dev>
In-Reply-To: <280140.patch.1d2a89161dd1@nixpkgs.nixlore.dev>
References: <280140@nixpkgs.nixlore.dev> <280140.patch.1d2a89161dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280140#discussion_r1448106898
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

For non-tagged releases, please use `unstable-YY-MM-DD`. That way it's order-able.
