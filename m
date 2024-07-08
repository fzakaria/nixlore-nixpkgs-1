From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 08 Jul 2024 14:52:44 +0000
Message-ID: <325541.rc1668794396@nixpkgs.nixlore.dev>
In-Reply-To: <325541@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1668794396
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4007,6 +4007,8 @@ with pkgs;
>  
>    ios-webkit-debug-proxy = callPackage ../development/mobile/ios-webkit-debug-proxy { };
>  
> +  weblate = callPackage ../servers/web-apps/weblate { };

I guess `pkgs/servers/web-apps/weblate/default.nix` should be moved to `pkgs/by-name/we/weblate/package.nix` and this line should be removed.
