From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nar-serve: 0.6.1 -> 0.7.0
Date: Wed, 31 Jul 2024 07:08:23 +0000
Message-ID: <330511.rc1698010169@nixpkgs.nixlore.dev>
In-Reply-To: <330511.rc1694060955@nixpkgs.nixlore.dev>
References: <330511@nixpkgs.nixlore.dev> <330511.rc1694060955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330511#discussion_r1698010169
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nar-serve.nix b/nixos/modules/services/networking/nar-serve.nix
> @@ -47,7 +49,7 @@ in
>        serviceConfig = {
>          Restart = "always";
>          RestartSec = "5s";
> -        ExecStart = "${pkgs.nar-serve}/bin/nar-serve";
> +        ExecStart = "${cfg.package}/bin/nar-serve";

thanks franz!
