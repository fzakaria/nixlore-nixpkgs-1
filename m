From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 12 Dec 2023 03:14:22 +0000
Message-ID: <273641.rc1423355426@nixpkgs.nixlore.dev>
In-Reply-To: <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.patch.4745b5edf3b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1423355426
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39843,6 +39843,8 @@ with pkgs;
>  
>    qucs-s = qt6Packages.callPackage ../applications/science/electronics/qucs-s { };
>  
> +  simulide = callPackage ../applications/science/electronics/simulide { };

For new packages, you need to add them to `pkgs/by-name` instead. Please check [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md). It won't be necessary to add the new package to this file.
