From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Fri, 22 Mar 2024 13:45:50 +0000
Message-ID: <296361.rc1535611350@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1527557874@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1527557874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1535611350
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/workout-tracker.nix b/nixos/modules/services/misc/workout-tracker.nix
> @@ -0,0 +1,121 @@
> [...]
> +        description = lib.mdDoc "Web interface address.";
> +      };
> +
> +      port = mkOption {
> +        type = types.port;
> +        default = 8080;
> +        description = lib.mdDoc "Web interface port.";
> +      };

Okay, I adopted solution from a different module, but please check.
