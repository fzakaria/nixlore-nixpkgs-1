From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmonia: 0.7.2 -> 0.7.3 (fixes build)
Date: Wed, 22 Nov 2023 22:28:23 +0000
Message-ID: <265404.rc1402767153@nixpkgs.nixlore.dev>
In-Reply-To: <265404.rc1391352410@nixpkgs.nixlore.dev>
References: <265404@nixpkgs.nixlore.dev> <265404.rc1391352410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265404#discussion_r1402767153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -28,6 +28,8 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    nix.settings.extra-allowed-users = [ "harmonia" ];

Normally yes but in the past I somehow ended up in a situation were that wasn't the case and I got very confused.
