From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages: Plasma 6.1.5 -> 6.2
Date: Tue, 08 Oct 2024 14:11:01 +0000
Message-ID: <341487.rc1791960766@nixpkgs.nixlore.dev>
In-Reply-To: <341487.rc1791673717@nixpkgs.nixlore.dev>
References: <341487@nixpkgs.nixlore.dev> <341487.rc1791673717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341487#discussion_r1791960766
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -249,10 +249,11 @@ in {
>  
>      xdg.portal.enable = true;
>      xdg.portal.extraPortals = [
> +      kdePackages.kwallet
>        kdePackages.xdg-desktop-portal-kde
>        pkgs.xdg-desktop-portal-gtk

Wasn't not having to depend on components of a DE you don't use the whole point of xdg-desktop-portal existing in the first place?
