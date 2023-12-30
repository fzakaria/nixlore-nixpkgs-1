From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logseq-webapp: init; logseq-webapp: init at 0.10.3
Date: Sat, 30 Dec 2023 02:26:50 +0000
Message-ID: <273532.rc1438459789@nixpkgs.nixlore.dev>
In-Reply-To: <273532.patch.134c875971b9@nixpkgs.nixlore.dev>
References: <273532@nixpkgs.nixlore.dev> <273532.patch.134c875971b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273532#discussion_r1438459789
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/logseq-webapp.nix b/nixos/modules/services/web-apps/logseq-webapp.nix
> @@ -0,0 +1,35 @@
> [...]
> +      '';
> +    };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    services.caddy = {

Do many other services use caddy as their web server? All of the other ones I've seen in nixpkgs have standardized on nginx.
