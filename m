From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Sun, 16 Nov 2025 19:47:26 +0000
Message-ID: <371458.rc2532188440@nixpkgs.nixlore.dev>
In-Reply-To: <371458.rc2532023355@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev> <371458.rc2532023355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#discussion_r2532188440
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,134 @@
> [...]
> +      environmentFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;
> +        default = null;
> +        example = "/run/secrets/lubelogger";
> +        description = ''
> +          Path to a file containing extra LubeLogger config options in the systemd `EnvironmentFile`
> +          format. Refer to the [documentation](https://docs.lubelogger.com/Advanced/Environment%20Variables)
> +          for supported options.

Done, thanks!
