From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Tue, 07 May 2024 19:13:12 +0000
Message-ID: <309585.rc1592948657@nixpkgs.nixlore.dev>
In-Reply-To: <309585.rc1592702730@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev> <309585.rc1592702730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#discussion_r1592948657
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -141,6 +143,28 @@ in {
> [...]
>        uinput events (e.g. for using Steam Input on Wayland)
>      '';
> +
> +    protontricks = mkOption {
> +      description = "Protontricks Steam integration";
> +      default = {};
> +      type = types.submodule {
> +        options = {

Why? What's the point of having gamescopeSession as a submodule then?
