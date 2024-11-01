From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 12:39:43 +0000
Message-ID: <332699.rc1825774412@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825236882@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825236882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825774412
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/module.nix b/nixos/modules/services/taler/module.nix
> @@ -0,0 +1,108 @@
> [...]
> +              internal = true;
> +              default = cfg.runtimeDir;
> +            };
> +          };
> +          taler = {
> +            CURRENCY = lib.mkOption {
> +              type = lib.types.str;
> +              defaultText = "None, you must set this yourself.";

The defaultText was intentional set to explicitly inform the user that they must set this setting.
