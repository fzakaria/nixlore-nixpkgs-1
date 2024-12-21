From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_runme:_3.8.3_=E2=86=92_3.10.2?=
Date: Sat, 21 Dec 2024 10:19:24 +0000
Message-ID: <366511.rc1894597591@nixpkgs.nixlore.dev>
In-Reply-To: <366511.rc1894517698@nixpkgs.nixlore.dev>
References: <366511@nixpkgs.nixlore.dev> <366511.rc1894517698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366511#discussion_r1894597591
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/runme/package.nix b/pkgs/by-name/ru/runme/package.nix
> @@ -13,13 +13,13 @@
> [...]
>      owner = "stateful";
>      repo = "runme";
>      rev = "v${version}";
> -    hash = "sha256-AnGh1Kg3CV4UkEwZ81QMeIf9whdeCglmCbfp8DC6N30=";
> +    hash = "sha256-KOEifQZVogw/3jPhm167YIM8PSGIwRhebDua5wRm0ZY=";
>    };
>  
>    vendorHash = "sha256-qOM66jiSjAU5e6eGrM8kgJxWJzxwgHpLadx5pTjNFOs=";

I see green ticks and queued jobs, no failures. 

It seems like this could be more explicit for new contributors.
