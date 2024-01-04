From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtas: init at 1.4.5
Date: Thu, 04 Jan 2024 22:40:44 +0000
Message-ID: <278372.rc1442317903@nixpkgs.nixlore.dev>
In-Reply-To: <278372@nixpkgs.nixlore.dev>
References: <278372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278372#discussion_r1442317903
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33315,6 +33315,8 @@ with pkgs;
>      boost = boost175;
>    };
>  
> +  libtas = callPackage ../applications/misc/libtas { };

Please move the package to `pkgs/by-name/li/libtas/package.nix` and drop this line, thanks.
