From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sat, 10 Aug 2024 18:06:40 +0000
Message-ID: <333700.rc1712683387@nixpkgs.nixlore.dev>
In-Reply-To: <333700.r2231486389@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.r2231486389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1712683387
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19303,6 +19303,8 @@ with pkgs;
>  
>    whatsapp-for-linux = callPackage ../applications/networking/instant-messengers/whatsapp-for-linux { };
>  
> +  whatsie = libsForQt5.callPackage ../applications/networking/instant-messengers/whatsie { };

```suggestion
  whatsie = callPackage ../applications/networking/instant-messengers/whatsie { };
```
