From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: support specifiying --allow-client-id
Date: Tue, 04 Feb 2025 08:52:36 +0000
Message-ID: <374939.rc1940748983@nixpkgs.nixlore.dev>
In-Reply-To: <374939.rc1940435101@nixpkgs.nixlore.dev>
References: <374939@nixpkgs.nixlore.dev> <374939.rc1940435101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374939#discussion_r1940748983
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -45,6 +45,11 @@ in
>          default = 14;
>        };
>      };
> +    allow-client-ids = lib.mkOption {
> +      description = "Client IDs to allow to connect";
> +      type = types.listOf types.str;

Oh, id is a uuid.  Thanks for pointing out and sorry for this noise.  `str` is fine then.  (I do not use this software.)
