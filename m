From: "yisraeldov" <yisraeldov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fennel-ls: init at 0.1.0
Date: Thu, 18 Jan 2024 01:18:24 +0000
Message-ID: <281653.rc1456700053@nixpkgs.nixlore.dev>
In-Reply-To: <281653.rc1456681293@nixpkgs.nixlore.dev>
References: <281653@nixpkgs.nixlore.dev> <281653.rc1456681293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281653#discussion_r1456700053
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18329,6 +18329,8 @@ with pkgs;
>      inherit (darwin) ditto;
>    };
>  
> +  fennel-ls = callPackage ../development/tools/language-servers/fennel-ls { };

Thanks for all the suggestions, implemented all except for this last one. 3:18 am here.
