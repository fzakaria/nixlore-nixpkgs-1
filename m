From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Thu, 02 Nov 2023 07:39:23 +0000
Message-ID: <264799.rc1379698187@nixpkgs.nixlore.dev>
In-Reply-To: <264799.r1709612018@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.r1709612018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r1379698187
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30509,6 +30509,8 @@ with pkgs;
>  
>    azpainter = callPackage ../applications/graphics/azpainter { };
>  
> +  bellepoule = callPackage ../applications/misc/bellepoule { };

Please move to `pkgs/by-name` and remove this line
