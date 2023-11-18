From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmonia: 0.7.2 -> 0.7.3 (fixes build)
Date: Sat, 18 Nov 2023 12:49:52 +0000
Message-ID: <265404.rc1398204067@nixpkgs.nixlore.dev>
In-Reply-To: <265404.rc1391352410@nixpkgs.nixlore.dev>
References: <265404@nixpkgs.nixlore.dev> <265404.rc1391352410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265404#discussion_r1398204067
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -28,6 +28,8 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    nix.settings.extra-allowed-users = [ "harmonia" ];

also the nixos test seems to work with it: https://github.com/NixOS/nixpkgs/pull/268303/files
