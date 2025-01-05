From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/strongswan: improve testing of both swanctl and base strongswan module
Date: Sun, 05 Jan 2025 18:25:56 +0000
Message-ID: <370840.rc1903318664@nixpkgs.nixlore.dev>
In-Reply-To: <370840.rc1903312395@nixpkgs.nixlore.dev>
References: <370840@nixpkgs.nixlore.dev> <370840.rc1903312395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370840#discussion_r1903318664
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
> @@ -81,6 +82,8 @@ in
>    options.services.strongswan = {
>      enable = mkEnableOption "strongSwan";
>  
> +    package = mkPackageOption pkgs "strongswan" { };

it's fixed now: 25ecc0ed58ca46f6d28afeacad0f7a20aacf3af0
