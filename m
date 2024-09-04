From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/orca: init, enable by default on Plasma
Date: Wed, 04 Sep 2024 20:32:59 +0000
Message-ID: <339069.rc1744378729@nixpkgs.nixlore.dev>
In-Reply-To: <339069.rc1743573675@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev> <339069.rc1743573675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069#discussion_r1744378729
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -245,6 +245,9 @@ in {
>      xdg.portal.configPackages = mkDefault [kdePackages.xdg-desktop-portal-kde];
>      services.pipewire.enable = mkDefault true;
>  
> +    # Enable screen reader by default
> +    services.orca.enable = mkDefault true;

KDE also explicitly say that distros should include Orca: https://community.kde.org/Distributions/Packaging_Recommendations
