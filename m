From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zint: 2.13.0 -> 2.15.0
Date: Sun, 06 Apr 2025 11:55:10 +0000
Message-ID: <395614.rc2030129438@nixpkgs.nixlore.dev>
In-Reply-To: <395614.rc2030124709@nixpkgs.nixlore.dev>
References: <395614@nixpkgs.nixlore.dev> <395614.rc2030124709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395614#discussion_r2030129438
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zint/package.nix b/pkgs/by-name/zi/zint/package.nix
> @@ -2,56 +2,45 @@
> [...]
> +    hash = "sha256-+dXIU66HIS2mE0pa99UemMMFBGCYjupUX8P7q3G7Nis=";
>    };
>  
> -  outputs = [
> -    "out"
> -    "dev"
> -  ];
> -

I guess this problem is in here somewhere:
https://github.com/NixOS/nixpkgs/blob/74a40410369a1c35ee09b8a1abee6f4acbedc059/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh#L72

Although, I'm not sure if that issue is worth the hassle to debug.
