From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/orca: init, enable by default on Plasma
Date: Mon, 09 Sep 2024 14:31:44 +0000
Message-ID: <339069.rc1750384116@nixpkgs.nixlore.dev>
In-Reply-To: <339069.rc1743573675@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev> <339069.rc1743573675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069#discussion_r1750384116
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

> IMO if you live in a country with embarrassingly slow internet aka Germany I'd rather take the 1.8GB Plasma 5 ISO than the current 3.2GB Plasma 6 one.

I doubt this has much to do with Orca.

I also don’t think that telling blind people they can only install stable is sensible.
