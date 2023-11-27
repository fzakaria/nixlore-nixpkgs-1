From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resources: init at 1.2.1
Date: Mon, 27 Nov 2023 09:27:18 +0000
Message-ID: <270250.rc1405873870@nixpkgs.nixlore.dev>
In-Reply-To: <270250.r1749977556@nixpkgs.nixlore.dev>
References: <270250@nixpkgs.nixlore.dev> <270250.r1749977556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270250#discussion_r1405873870
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35478,6 +35478,8 @@ with pkgs;
>  
>    snapmaker-luban = callPackage ../applications/misc/snapmaker-luban { };
>  
> +  resources = callPackage ../applications/system/resources { };
> +

Most new packages go to [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) these days, unless they have a good reason not to.
