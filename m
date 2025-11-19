From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lubelogger: init
Date: Wed, 19 Nov 2025 05:15:08 +0000
Message-ID: <371458.rc2540571422@nixpkgs.nixlore.dev>
In-Reply-To: <371458.rc2532197108@nixpkgs.nixlore.dev>
References: <371458@nixpkgs.nixlore.dev> <371458.rc2532197108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371458#discussion_r2540571422
X-GitHub-Login: MattSturgeon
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

> (The empty `[]` does work, it's the original Markdown syntax for implicit link names.)

Thanks, TIL.

I guess that's similar to implicit link text `[](foo)`, although I assume _this_ one is a markdown extension.
