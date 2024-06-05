From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/{ollama,open-webui}: minor service update
Date: Wed, 05 Jun 2024 05:03:36 +0000
Message-ID: <317286.rc1626953200@nixpkgs.nixlore.dev>
In-Reply-To: <317286.patch.309451127f37@nixpkgs.nixlore.dev>
References: <317286@nixpkgs.nixlore.dev> <317286.patch.309451127f37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317286#discussion_r1626953200
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
> @@ -12,55 +12,70 @@ in
> [...]
> +        example = "0.0.0.0";
> +        description = ''
> +          The host address which the Open-WebUI server HTTP interface listens to.
> +        '';
>        };
>  
>        port = lib.mkOption {
>          type = types.port;

Is `types.port` a real type? I had to use `types.ints.u16` in ollama's module since I couldn't find a port type.
