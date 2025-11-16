From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Sun, 16 Nov 2025 20:19:31 +0000
Message-ID: <371458.rc2532208691@nixpkgs.nixlore.dev>
In-Reply-To: <371458.rc2532197108@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev> <371458.rc2532197108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#discussion_r2532208691
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,133 @@
> [...]
> +      };
> +
> +      environmentFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;
> +        default = null;
> +        example = "/run/secrets/lubelogger";
> +        description = ''
> +          Path to a file containing extra LubeLogger config options in the systemd `EnvironmentFile` format. Refer to the [documentation][] for supported options.

Thanks, should have looked more closely.

(The empty `[]` does work, it's the original Markdown syntax for implicit link names. I  didn't know you could leave it off these days.)
