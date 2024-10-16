From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 16 Oct 2024 16:18:32 +0000
Message-ID: <326372.rc1803432010@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1803432010
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,258 @@
> [...]
> +
> +      environmentFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = "Environment file to load extra environment variables from.";
> +      };
> +
> +      extraArgs = mkOption {

This option is unused, it should probably added to `args`.
