From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add wayland and package option
Date: Tue, 06 Feb 2024 15:56:16 +0000
Message-ID: <285138.rc1480080386@nixpkgs.nixlore.dev>
In-Reply-To: <285138.rc1479324995@nixpkgs.nixlore.dev>
References: <285138@nixpkgs.nixlore.dev> <285138.rc1479324995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285138#discussion_r1480080386
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -6,19 +6,28 @@ in {
>    meta = { maintainers = with lib.maintainers; [ numkem ]; };
>  
>    options = {
> -    services.espanso = { enable = options.mkEnableOption (lib.mdDoc "Espanso"); };
> +    services.espanso = {
> +      enable = mkEnableOption (lib.mdDoc "Espanso");

I was unaware of this, thanks.
