From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] normaliz: init at 3.10.1
Date: Mon, 11 Dec 2023 11:15:21 +0000
Message-ID: <272530.rc1422319242@nixpkgs.nixlore.dev>
In-Reply-To: <272530.rc1418042416@nixpkgs.nixlore.dev>
References: <272530@nixpkgs.nixlore.dev> <272530.rc1418042416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272530#discussion_r1422319242
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39882,6 +39882,8 @@ with pkgs;
>      inherit (linuxPackages) nvidia_x11;
>    };
>  
> +  normaliz = callPackage ../applications/science/math/normaliz { };

The old sorting-by-category is legacy and discouraged.
When possible, the new packages should be put on this new hierarchy.

Especifically, `pkgs/applications/science/math/normaliz/default.nix` should be moved to `pkgs/by-name/no/normaliz/package.nix`.
