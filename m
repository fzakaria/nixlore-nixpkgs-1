From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redli: 0.13.0 -> 0.14.0
Date: Sun, 22 Dec 2024 18:31:50 +0000
Message-ID: <365625.rc1895019198@nixpkgs.nixlore.dev>
In-Reply-To: <365625.patch.f4acd809bb19@nixpkgs.nixlore.dev>
References: <365625@nixpkgs.nixlore.dev> <365625.patch.f4acd809bb19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365625#discussion_r1895019198
X-GitHub-Login: wolfgangwalther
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

Not sure what's going on here.
