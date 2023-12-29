From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmbootstrap: 2.0.0 -> 2.1.0
Date: Fri, 29 Dec 2023 10:31:45 +0000
Message-ID: <273042.rc1438140052@nixpkgs.nixlore.dev>
In-Reply-To: <273042.rc1437988636@nixpkgs.nixlore.dev>
References: <273042@nixpkgs.nixlore.dev> <273042.rc1437988636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273042#discussion_r1438140052
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
> @@ -1,21 +1,20 @@
> [...]
> -    hash = "sha256-nN4KUP9l3g5Q+QeWr4Fju2GiOyu2f7u94hz/VJlCYdw=";
> +    hash = "sha256-buCfQsi10LezDzYeplArmFRSc3vbjtl+FuTm/VUS2us=";
>    };
>  
> -  repo = fetchFromGitLab {
> -    domain = "gitlab.com";
> -    owner = "postmarketOS";
> +  repo = fetchFromSourcehut {

I guess they moved to Sourcehut completley
