From: "ajgon" <ajgon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sat, 10 Aug 2024 17:01:40 +0000
Message-ID: <333700.rc1712675075@nixpkgs.nixlore.dev>
In-Reply-To: <333700.rc1712658938@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.rc1712658938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1712675075
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19303,6 +19303,8 @@ with pkgs;
>  
>    whatsapp-for-linux = callPackage ../applications/networking/instant-messengers/whatsapp-for-linux { };
>  
> +  whatsie = libsForQt5.callPackage ../applications/networking/instant-messengers/whatsie { };

From what I noticed many packages in `all-packages.nix` use this, that's why I included it. I'm not that fluent in nix yet, but using standard `callPackage` wouldn't mean to prefix all qt references with `pkgs` etc.?
