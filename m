From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Mon, 14 Apr 2025 18:43:13 +0000
Message-ID: <392804.rc2042725359@nixpkgs.nixlore.dev>
In-Reply-To: <392804.rc2042712550@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.rc2042712550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2042725359
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -79,6 +79,42 @@ in
>  
>  {
>  
> +  imports = [
> +    (lib.mkRenamedOptionModule
> +      [ "services" "xserver" "desktopManager" "gnome" "enable" ]
> +      [ "services" "desktopManager" "gnome" "enable" ]
> +    )

tysm for pointing on, but i think om my *current* level of skills probably would be better to let it as-is :D
