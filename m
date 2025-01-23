From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Thu, 23 Jan 2025 22:17:17 +0000
Message-ID: <375435.rc1927754624@nixpkgs.nixlore.dev>
In-Reply-To: <375435.rc1923669744@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.rc1923669744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r1927754624
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -211,6 +211,20 @@ let
>        };
>      };
>  
> +    pkgsBolt = nixpkgsFun {

I think this sort of thing is useful to have. For what it's worth. I don't think its existence needs to promise that it will work, much the same as for pkgsStatic and friends as well. It is quite powerful to have a simple name for this thing to reach for from the shell.
