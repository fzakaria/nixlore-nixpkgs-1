From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Tue, 26 Mar 2024 15:35:16 +0000
Message-ID: <296361.rc1539504279@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1538083549@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1538083549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1539504279
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
> @@ -0,0 +1,123 @@
> [...]
> +            };
> +
> +            stateDir = lib.mkOption {
> +              default = "/var/lib/workout-tracker";
> +              type = types.str;
> +              description = "Workout-tracker data directory.";
> +            };
> +          };

This looks good to me! I would probably remove `WT_BIND` from the example, as a user can think that they should set it
