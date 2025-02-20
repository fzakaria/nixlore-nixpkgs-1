From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 20 Feb 2025 16:15:21 +0000
Message-ID: <329213.rc1963893526@nixpkgs.nixlore.dev>
In-Reply-To: <329213.patch.5ee46705af97@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.patch.5ee46705af97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1963893526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18348,4 +18348,7 @@ with pkgs;
>    rustdesk-flutter = callPackage ../by-name/ru/rustdesk-flutter/package.nix {
>      flutter = flutter324;
>    };
> +
> +  openfoam-com_2412 = callPackage ./../by-name/op/openfoam-com/2412.nix { };

Please find a spot not at the bottom or top of the file.
