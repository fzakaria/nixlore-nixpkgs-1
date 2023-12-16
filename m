From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/winbox: init
Date: Sat, 16 Dec 2023 01:05:37 +0000
Message-ID: <274519.rc1428624437@nixpkgs.nixlore.dev>
In-Reply-To: <274519.patch.700959c8eea7@nixpkgs.nixlore.dev>
References: <274519@nixpkgs.nixlore.dev> <274519.patch.700959c8eea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274519#discussion_r1428624437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/winbox.nix b/nixos/modules/programs/winbox.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +let
> +  cfg  = config.programs.winbox;
> +in
> +{
> +  options.programs.winbox = {
> +    enable = lib.mkEnableOption ("MikroTik Winbox");
> +    package = lib.mkPackageOption pkgs "winbox" { };

This option is unused. Did you forget something?
