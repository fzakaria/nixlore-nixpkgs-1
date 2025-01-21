From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Tue, 21 Jan 2025 03:15:20 +0000
Message-ID: <374070.rc1923011301@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1923010394@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1923010394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1923011301
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,141 @@
> [...]
> +      type = types.path;
> +      default = "/var/lib/recyclarr";
> +      description = "Working directory for recyclarr.";
> +    };
> +
> +    schedule = mkOption {
> +      type = types.str;
> +      default = "*-*-* 04:00:00"; # Every day at 4 AM

Also, it probably could use the random delay, persistence, etc... options that usually go with a timer.
