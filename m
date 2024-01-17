From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Wed, 17 Jan 2024 12:23:07 +0000
Message-ID: <275730.rc1455426369@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1454231808@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1454231808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1455426369
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,79 @@
> [...]
> +let
> +  cfg = config.services.ctrld;
> +  settingsFormat = pkgs.formats.toml {};
> +in {
> +
> +  options.services.ctrld = {
> +    enable = mkEnableOption "ctrld service";
> +

Done.
