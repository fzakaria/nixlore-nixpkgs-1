From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: refactor to use ophcrack
Date: Mon, 29 Jul 2024 07:15:51 +0000
Message-ID: <327030.rc1694706614@nixpkgs.nixlore.dev>
In-Reply-To: <327030.patch.c30be260a965@nixpkgs.nixlore.dev>
References: <327030@nixpkgs.nixlore.dev> <327030.patch.c30be260a965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327030#discussion_r1694706614
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11153,6 +11153,8 @@ with pkgs;
>  
>    ophis = python3Packages.callPackage ../development/compilers/ophis { };
>  
> +  ophcrack-cli = ophcrack.override { enableGui = false; };

So `c` is behind `i`... And how old is your local checkout?
