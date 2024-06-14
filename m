From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmonad-log: 0.1.0 -> 0.1.0-unstable-2024-06-14
Date: Fri, 14 Jun 2024 09:25:17 +0000
Message-ID: <318266.rc1639542713@nixpkgs.nixlore.dev>
In-Reply-To: <318266.rc1639529168@nixpkgs.nixlore.dev>
References: <318266@nixpkgs.nixlore.dev> <318266.rc1639529168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318266#discussion_r1639542713
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xmonad-log/default.nix b/pkgs/tools/misc/xmonad-log/default.nix
> @@ -1,21 +1,28 @@
> [...]
> +    })
> +  ];
> +
> +  vendorHash = "sha256-58zK6t3rb+19ilaQaNgsMVFQBYKPIV40ww8klrGbpnw=";
> +  proxyVendor = true;
>  
> -  meta = with lib; {
> +  meta = with lib;    {

Indeed, not sure how that happened.
