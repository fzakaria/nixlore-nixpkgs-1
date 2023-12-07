From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Thu, 07 Dec 2023 10:41:16 +0000
Message-ID: <272501.rc1418752866@nixpkgs.nixlore.dev>
In-Reply-To: <272501.rc1417924120@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.rc1417924120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1418752866
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +  options.services.rustdesk-server = with lib; with types; {
> +    enable = mkEnableOption "enable RustDesk";
> +
> +    package = mkOption {
> +      type = package;
> +      description = "The directus package to use";
> +      default = pkgs.rustdesk-server;
> +    };

Haha, just a copy-paste error indeed, I used my directus module as a template 😄

Thanks, I always forget about this mkPackageOption helper!
