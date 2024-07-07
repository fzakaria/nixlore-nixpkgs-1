From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Sun, 07 Jul 2024 14:10:48 +0000
Message-ID: <325175.rc1667702577@nixpkgs.nixlore.dev>
In-Reply-To: <325175.rc1667669837@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev> <325175.rc1667669837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#discussion_r1667702577
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      gitRelease = {
> +        version = "19.0.0-git";
> +        rev = "9b9405621bcc55b74d2177c960c21f62cc95e6fd";
> +        rev-version = "19.0.0-unstable-2024-06-30";
> +        sha256 = "sha256-Tlk+caav7e7H6bha8YQyOl+x2iNk9iH7xKpHQkWQyJ4=";
> +      };
> +    }
> +  ];

Ok, I made it work with an attr set.
