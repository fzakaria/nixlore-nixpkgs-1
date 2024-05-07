From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Tue, 07 May 2024 15:41:46 +0000
Message-ID: <309585.rc1592703308@nixpkgs.nixlore.dev>
In-Reply-To: <309585.patch.fcaec6bdf72d@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev> <309585.patch.fcaec6bdf72d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#discussion_r1592703308
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -141,6 +143,28 @@ in {
> [...]
> +
> +    protontricks = mkOption {
> +      description = "Protontricks Steam integration";
> +      default = {};
> +      type = types.submodule {
> +        options = {
> +          enable = mkEnableOption "Protontricks";
> +          package = mkOption {

```suggestion
          package = mkPackageOption pkgs "protontricks";
```
