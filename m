From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Wed, 09 Apr 2025 09:14:08 +0000
Message-ID: <370473.rc2034869358@nixpkgs.nixlore.dev>
In-Reply-To: <370473.rc2030915060@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev> <370473.rc2030915060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#discussion_r2034869358
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baikal.nix b/nixos/modules/services/web-apps/baikal.nix
> @@ -0,0 +1,134 @@
> [...]
> +      virtualHosts."${cfg.virtualHost}" = {
> +        root = "${cfg.package}/share/php/baikal/html";
> +        locations."/" = {
> +          index = "index.php";
> +        };
> +        extraConfig = ''
> +          rewrite ^/.well-known/caldav /dav.php redirect;
> +          rewrite ^/.well-known/carddav /dav.php redirect;

Done.
