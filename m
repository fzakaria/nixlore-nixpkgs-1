From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add plainRedirectExtraConfig
Date: Sat, 09 Aug 2025 17:06:14 +0000
Message-ID: <340170.rc2264861897@nixpkgs.nixlore.dev>
In-Reply-To: <340170.rc2051175192@nixpkgs.nixlore.dev>
References: <340170@nixpkgs.nixlore.dev> <340170.rc2051175192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340170#discussion_r2264861897
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -320,6 +320,15 @@ with lib;
>        '';
>      };
>  
> +    extraConfigForceSSL = mkOption {
> +      type = types.lines;
> +      default = "";

I think the example is good. I've put it in the documentation instead to not misuse `example`.
