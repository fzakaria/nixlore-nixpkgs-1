From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 16 Jun 2025 02:49:33 +0000
Message-ID: <332296.rc2148956846@nixpkgs.nixlore.dev>
In-Reply-To: <332296.rc2135041704@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.rc2135041704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2148956846
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,233 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "openthread-border-router" { };
> +
> +    radioDevice = lib.mkOption {
> +      type = lib.types.str;
> +      default = "/dev/ttyUSB0";
> +      description = "The device name of the serial port of the radio device";
> +    };

Good catch. Removed.
