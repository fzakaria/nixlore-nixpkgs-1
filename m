From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 16:12:02 +0000
Message-ID: <279011.rc1747383270@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1747375017@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1747375017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1747383270
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,280 @@
> [...]
> +              example = "::";
> +              description = ''
> +                The address (IPv4, IPv6 or DNS) for the gancio server to listen on.
> +              '';
> +            };
> +            port = mkOption {
> +              type = types.port;
> +              default = 13120;

This is the default port for gancio, this is fine.
https://framagit.org/les/gancio/-/blob/master/server/config.js#L11
