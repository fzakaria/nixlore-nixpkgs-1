From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ssh3: init at 0.1.7, nixos/ssh3: init
Date: Thu, 18 Apr 2024 11:51:20 +0000
Message-ID: <274704.rc1570574199@nixpkgs.nixlore.dev>
In-Reply-To: <274704.rc1568807686@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev> <274704.rc1568807686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704#discussion_r1570574199
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/ssh3-server.nix b/nixos/modules/services/networking/ssh/ssh3-server.nix
> @@ -0,0 +1,99 @@
> [...]
> +            };
> +            port = mkOption {
> +              type = port;
> +              description = ''
> +                Port to listen to.
> +              '';
> +            };
> +          };

This means that you need to reparse the data if you need to introspect config for some reason. I would find this a bit bizarre, is it a nitpick or a blocker in your eyes? :P
