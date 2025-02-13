From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Thu, 13 Feb 2025 19:51:42 +0000
Message-ID: <373576.rc1955129280@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1951771108@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1951771108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1955129280
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +39,64 @@ in
>          '';
>        };
>  
> +      apiKeyFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;
> +        description = "Path to the file containing the API key for Sonarr (32 chars).";

please look at it again.
