From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add protontricks submodule
Date: Tue, 07 May 2024 15:41:19 +0000
Message-ID: <309585.rc1592702730@nixpkgs.nixlore.dev>
In-Reply-To: <309585.patch.fcaec6bdf72d@nixpkgs.nixlore.dev>
References: <309585@nixpkgs.nixlore.dev> <309585.patch.fcaec6bdf72d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309585#discussion_r1592702730
X-GitHub-Login: Atemu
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

This does not need to be a submodule.

```suggestion
    protontricks = {
```
