From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Wed, 07 May 2025 14:18:13 +0000
Message-ID: <404903.rc2077744774@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#discussion_r2077744774
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17877,4 +17877,7 @@ with pkgs;
>    rustdesk-flutter = callPackage ../by-name/ru/rustdesk-flutter/package.nix {
>      flutter = flutter324;
>    };
> +
> +  gysmo = callPackage ../by-name/gy/gysmo/package.nix { };

This is not needed if the package [resides in `by-name` and no argument is provided](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#name-based-package-directories).
