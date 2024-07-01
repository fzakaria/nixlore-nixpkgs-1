From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.taskchampion-sync-server: init
Date: Mon, 01 Jul 2024 06:09:13 +0000
Message-ID: <318892.rc1660514835@nixpkgs.nixlore.dev>
In-Reply-To: <318892.rc1660461682@nixpkgs.nixlore.dev>
References: <318892@nixpkgs.nixlore.dev> <318892.rc1660461682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318892#discussion_r1660514835
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/taskchampion-sync-server.nix b/nixos/modules/services/misc/taskchampion-sync-server.nix
> @@ -0,0 +1,85 @@
> [...]
> +        };
> +      };
> +    };
> +
> +    systemd.services.taskchampion-sync-server = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {

OK. I agree.
