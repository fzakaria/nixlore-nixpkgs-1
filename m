From: "medv" <medv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lazygit: init
Date: Wed, 10 Apr 2024 01:41:21 +0000
Message-ID: <302559.rc1558662037@nixpkgs.nixlore.dev>
In-Reply-To: <302559.rc1556185030@nixpkgs.nixlore.dev>
References: <302559@nixpkgs.nixlore.dev> <302559.rc1556185030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302559#discussion_r1558662037
X-GitHub-Login: medv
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

At the very least it's useful to link to something like https://github.com/jesseduffield/lazygit/blob/master/docs/Config.md

The implementation details portion of it has still been useful sometimes, but it's the reference to documentation that saves the most time when consuming programs imo
