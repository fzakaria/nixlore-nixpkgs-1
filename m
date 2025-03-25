From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 25 Mar 2025 19:07:08 +0000
Message-ID: <392837.rc2012772748@nixpkgs.nixlore.dev>
In-Reply-To: <392837.rc2012650691@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.rc2012650691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2012772748
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,173 @@
> [...]
> +        alsa-utils
> +        cosmic-applets
> +        cosmic-applibrary
> +        cosmic-bg
> +        (cosmic-comp.override { useXWayland = cfg.xwayland.enable; })
> +        cosmic-edit
> +        cosmic-files
> +        (config.services.displayManager.cosmic-greeter.package)

Un-resolving this conversation for a question. Do you mind if, instead of adding the greeter package from the cosmic module, I add it from the cosmic-greeter module?
