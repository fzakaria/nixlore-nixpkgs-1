From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kdePackages: Frameworks 6.14 -> 6.15, Plasma 6.3.5 -> 6.4
Date: Wed, 21 May 2025 14:37:33 +0000
Message-ID: <407400.rc2100467626@nixpkgs.nixlore.dev>
In-Reply-To: <407400.rc2100136232@nixpkgs.nixlore.dev>
References: <407400@nixpkgs.nixlore.dev> <407400.rc2100136232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407400#discussion_r2100467626
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -110,6 +110,7 @@ in
>  
>            # Core Plasma parts
>            kwin
> +          kwin-x11

Should be okay as long as x11 continues working. I still am on x11 mainly due to https://bugs.kde.org/show_bug.cgi?id=502647 :sweat_smile:.
