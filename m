From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Wed, 21 May 2025 12:14:30 +0000
Message-ID: <407400.rc2100136232@nixpkgs.nixlore.dev>
In-Reply-To: <407400.patch.a3d359ccd683@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev> <407400.patch.a3d359ccd683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#discussion_r2100136232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -110,6 +110,7 @@ in
>  
>            # Core Plasma parts
>            kwin
> +          kwin-x11

Would it be theoretically possible to drop x11 support with by removing and only rely on wayland or does it break xwayland? 🤔
