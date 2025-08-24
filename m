From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Sun, 24 Aug 2025 20:47:23 +0000
Message-ID: <423867.rc2296801806@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2296799492@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2296799492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2296801806
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,744 @@
> [...]
> +    RAILS_ENV = "production";
> +    NODE_ENV = "production";
> +
> +    SELF_HOSTED = "true";
> +    STORE_GEODATA = "true";
> +    APPLICATION_PROTOCOL = "http";
> +    TIME_ZONE = config.time.timeZone; # otherwise upstream forces it to Europe/London
> +    DOMAIN = cfg.localDomain;

Hm interesting. I only tested on localhost, so maybe that's why it worked. I'll look into it, but I'm very busy in the next 2-3 weeks. Hopefully I'll be able to resume this PR by then.
