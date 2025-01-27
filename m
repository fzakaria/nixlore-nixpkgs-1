From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Mon, 27 Jan 2025 20:30:32 +0000
Message-ID: <374070.rc1931150288@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1923010394@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1923010394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1931150288
X-GitHub-Login: omares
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

Had those in my `systemd.timers` definition below; I will move them to the option.
