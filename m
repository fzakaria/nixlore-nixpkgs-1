From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 18:56:11 +0000
Message-ID: <394621.rc2596518732@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2596487017@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2596487017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596518732
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,245 @@
> [...]
> +        (attrsOf (oneOf [
> +          bool
> +          int
> +          str
> +        ]));
> +      default = { };
> +      description = ''
> +        Environment variables settings for spliit.

I guess the PORT env variable is just a next feature.
