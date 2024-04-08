From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lazygit: init
Date: Mon, 08 Apr 2024 17:40:26 +0000
Message-ID: <302559.rc1556193289@nixpkgs.nixlore.dev>
In-Reply-To: <302559.rc1556185030@nixpkgs.nixlore.dev>
References: <302559@nixpkgs.nixlore.dev> <302559.rc1556185030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302559#discussion_r1556193289
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/lazygit.nix b/nixos/modules/programs/lazygit.nix
> @@ -0,0 +1,35 @@
> [...]
> +    package = lib.mkPackageOption pkgs "lazygit" { };
> +
> +    settings = lib.mkOption {
> +      inherit (settingsFormat) type;
> +      default = { };
> +      description = lib.mdDoc ''
> +        Lazygit configuration.
> +

I thought it's implementation details and it makes no sense to expose that to users.
