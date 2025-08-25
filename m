From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 25 Aug 2025 09:45:59 +0000
Message-ID: <423867.rc2297641395@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2296799492@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2296799492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2297641395
X-GitHub-Login: hesiod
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

No worries, I'm already testing this PR locally and it seems to run fine. Saw the TODOs of course, but the basic requirements are looking good already imho.

I'll happily review the PR as soon as you're ready, but no pressure, take the time you need.
