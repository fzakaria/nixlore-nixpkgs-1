From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/routinator: init module
Date: Sat, 08 Feb 2025 14:29:23 +0000
Message-ID: <380046.rc1947835866@nixpkgs.nixlore.dev>
In-Reply-To: <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
References: <380046@nixpkgs.nixlore.dev> <380046.patch.c468f4e2614d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380046#discussion_r1947835866
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
> @@ -0,0 +1,71 @@
> [...]
> +      example = literalExpression ''
> +
> +        {
> +          repository-dir = "/var/lib/routinator/rpki-cache";
> +          rtr-listen = [ "127.0.0.1:3323" ];
> +          http-listen = [ "127.0.0.1:8323" ];
> +        }
> +      '';

The example is probably not needed, if it matches the defaults.
