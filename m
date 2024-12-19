From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add plainRedirectExtraConfig
Date: Thu, 19 Dec 2024 07:19:45 +0000
Message-ID: <340170.rc1891261420@nixpkgs.nixlore.dev>
In-Reply-To: <340170.patch.7e58bfdf3819@nixpkgs.nixlore.dev>
References: <340170@nixpkgs.nixlore.dev> <340170.patch.7e58bfdf3819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340170#discussion_r1891261420
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -170,6 +170,15 @@ with lib;
>        '';
>      };
>  
> +    forceSSLExtraConfig = mkOption {

Rename to `extraConfigForceSSL` and move it after `extraConfig`?
