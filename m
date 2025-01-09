From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homer: init
Date: Thu, 09 Jan 2025 22:10:19 +0000
Message-ID: <368594.rc1909488789@nixpkgs.nixlore.dev>
In-Reply-To: <368594.rc1901004885@nixpkgs.nixlore.dev>
References: <368594@nixpkgs.nixlore.dev> <368594.rc1901004885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368594#discussion_r1909488789
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homer.nix b/nixos/modules/services/web-apps/homer.nix
> @@ -0,0 +1,197 @@
> [...]
> +        then homerPackageWithConfig
> +        else cfg.package;
> +      '';
> +      type = lib.types.package;
> +      description = ''
> +        Final derivation containing the fully built static files
> +      '';
> +    };

please look again
