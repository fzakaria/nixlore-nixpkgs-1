From: "dvcorreia" <dvcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/whoami: init module
Date: Wed, 09 Apr 2025 15:29:25 +0000
Message-ID: <397396.rc2035625207@nixpkgs.nixlore.dev>
In-Reply-To: <397396.patch.3ae07e6d127c@nixpkgs.nixlore.dev>
References: <397396@nixpkgs.nixlore.dev> <397396.patch.3ae07e6d127c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397396#discussion_r2035625207
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/whoami.nix b/nixos/modules/services/web-apps/whoami.nix
> @@ -0,0 +1,90 @@
> [...]
> +    enable = lib.mkEnableOption "whoami";
> +
> +    package = lib.mkPackageOption pkgs "whoami" { };
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      description = "The port whoami should listen on.";
> +      default = 8000;

Is there a reason to not keep the default port `80`?
