From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/{ollama,open-webui}: minor service update
Date: Wed, 05 Jun 2024 05:11:02 +0000
Message-ID: <317286.rc1626960359@nixpkgs.nixlore.dev>
In-Reply-To: <317286.rc1626948643@nixpkgs.nixlore.dev>
References: <317286@nixpkgs.nixlore.dev> <317286.rc1626948643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317286#discussion_r1626960359
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -116,6 +116,13 @@ in
> [...]
>          '';
>        };
> +      openFirewall = lib.mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to open the default ports in the firewall for the Ollama server.
> +        '';

Updated, thanks!
