From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_runme:_3.8.3_=E2=86=92_3.10.2?=
Date: Sat, 21 Dec 2024 10:11:32 +0000
Message-ID: <366511.rc1894596649@nixpkgs.nixlore.dev>
In-Reply-To: <366511.rc1894517698@nixpkgs.nixlore.dev>
References: <366511@nixpkgs.nixlore.dev> <366511.rc1894517698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366511#discussion_r1894596649
X-GitHub-Login: kirillrdy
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

not sure what you are looking at that makes you think CI is fine 

![image](https://github.com/user-attachments/assets/6b5d419a-0bf9-405a-aba7-93a41b8c050f)

as for why it didn't fail for your local build

https://nixos.org/manual/nixpkgs/unstable/#chap-pkgs-fetchers-caveats
