From: "Denperidge" <Denperidge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Syncthing: implemented folder type
Date: Mon, 01 Jul 2024 07:40:50 +0000
Message-ID: <308832.rc1660608202@nixpkgs.nixlore.dev>
In-Reply-To: <308832.rc1660376530@nixpkgs.nixlore.dev>
References: <308832@nixpkgs.nixlore.dev> <308832.rc1660376530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308832#discussion_r1660608202
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -368,6 +368,15 @@ in {
>                      '';
>                    };
>  
> +                  type = mkOption {
> +                    type = enum [ "sendreceive" "sendonly" "receiveonly" "receiveencrypted" ];

Let’s give it a shot!
