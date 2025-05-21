From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Wed, 21 May 2025 14:33:14 +0000
Message-ID: <407400.rc2100458333@nixpkgs.nixlore.dev>
In-Reply-To: <407400.rc2100136232@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev> <407400.rc2100136232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#discussion_r2100458333
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -110,6 +110,7 @@ in
>  
>            # Core Plasma parts
>            kwin
> +          kwin-x11

If we do that, the X11 session will still appear available, but be completely broken. I'd rather not.
