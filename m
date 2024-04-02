From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Tue, 02 Apr 2024 21:47:32 +0000
Message-ID: <277368.rc1548649468@nixpkgs.nixlore.dev>
In-Reply-To: <277368.patch.346d23fdf267@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.patch.346d23fdf267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1548649468
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
> @@ -0,0 +1,208 @@
> [...]
> +    };
> +    environmentFile = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      description = lib.mdDoc ''
> +        File containing environment variables to be passed to the mautrix-signal service,
> +        in which secret tokens can be specified securely by optionally defining a value for
> +        `MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET`.

I cannot find any documentation on this environment variable, can you add a pointer to its usage?
