From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: support specifiying --allow-client-id
Date: Wed, 05 Feb 2025 04:30:53 +0000
Message-ID: <374939.rc1942230581@nixpkgs.nixlore.dev>
In-Reply-To: <374939.rc1940434540@nixpkgs.nixlore.dev>
References: <374939@nixpkgs.nixlore.dev> <374939.rc1940434540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374939#discussion_r1942230581
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -45,6 +45,11 @@ in
>          default = 14;
>        };
>      };
> +    allow-client-ids = lib.mkOption {

Done.
