From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Thu, 16 Oct 2025 15:23:09 +0000
Message-ID: <332296.rc2436455419@nixpkgs.nixlore.dev>
In-Reply-To: <332296.rc2061190201@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.rc2061190201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2436455419
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,234 @@
> [...]
> +        default = "::";
> +        description = "The address on which to listen for REST API requests";
> +        example = "::";
> +      };
> +
> +      listenPort = lib.mkOption {
> +        type = lib.types.port;
> +        default = 8081;

You should add the warning to the description.
