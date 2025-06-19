From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic: add orca (screen reader) support
Date: Thu, 19 Jun 2025 06:44:35 +0000
Message-ID: <417847.rc2156260909@nixpkgs.nixlore.dev>
In-Reply-To: <417847.rc2155303261@nixpkgs.nixlore.dev>
References: <417847@nixpkgs.nixlore.dev> <417847.rc2155303261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417847#discussion_r2156260909
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -162,6 +162,7 @@ in
>      services.avahi.enable = lib.mkDefault true;
>      services.gnome.gnome-keyring.enable = lib.mkDefault true;
>      services.gvfs.enable = lib.mkDefault true;
> +    services.orca.enable = lib.mkDefault true;

Initially I was reluctant to add the `notExcluded` function but I found some use of it. Address this particular review comment with the latest force push.
