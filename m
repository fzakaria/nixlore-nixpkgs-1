From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redli: 0.13.0 -> 0.14.0
Date: Wed, 25 Dec 2024 21:42:43 +0000
Message-ID: <365625.rc1897483697@nixpkgs.nixlore.dev>
In-Reply-To: <365625.rc1895019198@nixpkgs.nixlore.dev>
References: <365625@nixpkgs.nixlore.dev> <365625.rc1895019198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365625#discussion_r1897483697
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redli/package.nix b/pkgs/by-name/re/redli/package.nix
> @@ -6,16 +6,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-uXTzDRluBP9pm0SM8sIiGIvvbwATO60JQfQpXWGl5EA=";
> +    hash = "sha256-BbhjelDY8z4ME2zzataMfDGyice0XZSb1r3wCLxspks=";
>    };
>  
> -  vendorHash = null;
> +  vendorHash = "sha256-6zCkor/fQXKw2JxOKyVjsdsSI6BT7beAs4P0AlSXupE=";

It was part of the initial file https://github.com/NixOS/nixpkgs/pull/156740 but now it seems to work with a fixed hash so why not
