From: "yannickulrich" <yannickulrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] normaliz: init at 3.10.1
Date: Sat, 09 Dec 2023 13:03:02 +0000
Message-ID: <272530.rc1421416136@nixpkgs.nixlore.dev>
In-Reply-To: <272530.rc1418042416@nixpkgs.nixlore.dev>
References: <272530@nixpkgs.nixlore.dev> <272530.rc1418042416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272530#discussion_r1421416136
X-GitHub-Login: yannickulrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39882,6 +39882,8 @@ with pkgs;
>      inherit (linuxPackages) nvidia_x11;
>    };
>  
> +  normaliz = callPackage ../applications/science/math/normaliz { };

I'm sorry, I'm not sure what you want me to do here. Do you want me to move the entire package to `pkgs/by-name/no/normaliz`? Is the old sorting by category completely discontinued or should I eg. symlink it to `pkgs/applications/science/math/`
