From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nezha-agent: init at 0.16.1
Date: Sun, 31 Mar 2024 19:42:57 +0000
Message-ID: <281278.rc1545791805@nixpkgs.nixlore.dev>
In-Reply-To: <281278.rc1545787586@nixpkgs.nixlore.dev>
References: <281278@nixpkgs.nixlore.dev> <281278.rc1545787586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281278#discussion_r1545791805
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/nezha-agent.nix b/nixos/modules/services/monitoring/nezha-agent.nix
> @@ -0,0 +1,110 @@
> [...]
> +      passwordFile = lib.mkOption {
> +        type = with lib.types; nullOr str;
> +        default = null;
> +        description = lib.mdDoc ''
> +          Path to the file contained the password from dashboard.
> +        '';
> +      };
> +      password = lib.mkOption {

Removed now
