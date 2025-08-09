From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Sat, 09 Aug 2025 13:02:02 +0000
Message-ID: <416148.rc2264700729@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2262831832@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2262831832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2264700729
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,532 @@
> [...]
> +          http = {
> +            endpoint = "http://localhost:${toString finalSettings.server.internal_port}/api/v1/traefik-config";
> +            pollInterval = "5s";
> +          };
> +        };
> +        experimental.plugins.badger = {
> +          moduleName = "github.com/fosrl/badger";
> +          version = "v1.1.0";

How is this generally done? I cant seem to find other modules that do this.
