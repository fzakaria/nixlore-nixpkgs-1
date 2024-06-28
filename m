From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: fix wayland option
Date: Fri, 28 Jun 2024 14:57:25 +0000
Message-ID: <317457.rc1658883065@nixpkgs.nixlore.dev>
In-Reply-To: <317457.patch.f13e08ac0e69@nixpkgs.nixlore.dev>
References: <317457@nixpkgs.nixlore.dev> <317457.patch.f13e08ac0e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317457#discussion_r1658883065
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -8,6 +8,11 @@ in {
>    options = {
>      services.espanso = {
>        enable = mkEnableOption "Espanso";
> +      wayland = mkOption {

You can directly `mkEnableOption` with "using the Wayland compatible espanso package".
