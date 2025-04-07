From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xivlauncher: init module, add gamemode support
Date: Mon, 07 Apr 2025 20:52:26 +0000
Message-ID: <396815.rc2031992564@nixpkgs.nixlore.dev>
In-Reply-To: <396815.patch.b5b1c6d6c93f@nixpkgs.nixlore.dev>
References: <396815@nixpkgs.nixlore.dev> <396815.patch.b5b1c6d6c93f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396815#discussion_r2031992564
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xivlauncher.nix b/nixos/modules/programs/xivlauncher.nix
> @@ -0,0 +1,28 @@
> [...]
> +in
> +{
> +  options.programs.xivlauncher = {
> +    enable = lib.mkEnableOption "Custom launcher for FFXIV";
> +
> +    enableGameMode = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;

I'm not sure how other modules do this, but I think this should be tied to `programs.gamemode.enable` somehow
