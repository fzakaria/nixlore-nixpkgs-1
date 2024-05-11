From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-ffmpeg-prebuilt: init at 0.89.0
Date: Sat, 11 May 2024 10:58:16 +0000
Message-ID: <310810.rc1597424546@nixpkgs.nixlore.dev>
In-Reply-To: <310810.r2051181249@nixpkgs.nixlore.dev>
References: <310810@nixpkgs.nixlore.dev> <310810.r2051181249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310810#discussion_r1597424546
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19227,6 +19227,8 @@ with pkgs;
>      sdk = true;
>    };
>  
> +  nwjs-ffmpeg-prebuilt = callPackage ../development/tools/nwjs-ffmpeg-prebuilt { };

Please move to pkgs/by-name and remove this line
