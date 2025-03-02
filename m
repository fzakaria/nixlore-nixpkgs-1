From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: add simple listen.host setting, add example
Date: Sun, 02 Mar 2025 10:26:53 +0000
Message-ID: <386318.rc1976592703@nixpkgs.nixlore.dev>
In-Reply-To: <386318.patch.1e3e30d56649@nixpkgs.nixlore.dev>
References: <386318@nixpkgs.nixlore.dev> <386318.patch.1e3e30d56649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386318#discussion_r1976592703
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/vhost-options.nix b/nixos/modules/services/web-servers/h2o/vhost-options.nix
> @@ -37,6 +37,15 @@ in
> [...]
>      };
>  
> +    host = mkOption {
> +      type = types.nullOr types.nonEmptyStr;
> +      default = null;
> +      example = "127.0.0.1";
> +      description = ''
> +        Set the host address for this virtual host.

Please link to the docs of the directive this sets, so people know what syntax is allowed here.
