From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workout-tracker: init at 0.10.5
Date: Sun, 17 Mar 2024 17:11:19 +0000
Message-ID: <296361.rc1527564523@nixpkgs.nixlore.dev>
In-Reply-To: <296361.rc1527557874@nixpkgs.nixlore.dev>
References: <296361@nixpkgs.nixlore.dev> <296361.rc1527557874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296361#discussion_r1527564523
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

I think I made the changes as laid out in `settings-optiona.sections.md` now, but please check. I have not written a module before.
