From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/orca: init, enable by default on Plasma
Date: Wed, 04 Sep 2024 11:21:29 +0000
Message-ID: <339069.rc1743578070@nixpkgs.nixlore.dev>
In-Reply-To: <339069.rc1743573675@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev> <339069.rc1743573675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069#discussion_r1743578070
X-GitHub-Login: K900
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

It's for accessibility. ISO size is better than people not being able to use the system.
