From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Tue, 14 Jan 2025 20:44:42 +0000
Message-ID: <373576.rc1915575464@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1915521258@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1915521258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1915575464
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +36,31 @@ in
> [...]
> +          UpdateMechanism = "external";
> +          Branch = "main";
> +          InstanceName = "Sonarr";
> +        '';
> +      };
> +
> +      apiKeyFile = lib.mkOption {
> +        type = lib.types.path;

done
