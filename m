From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: add extraSessionCommands option
Date: Wed, 29 May 2024 16:36:00 +0000
Message-ID: <267471.rc1619185573@nixpkgs.nixlore.dev>
In-Reply-To: <267471.patch.385a87c5f8f0@nixpkgs.nixlore.dev>
References: <267471@nixpkgs.nixlore.dev> <267471.patch.385a87c5f8f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267471#discussion_r1619185573
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dwm.nix b/nixos/modules/services/x11/window-managers/dwm.nix
> @@ -15,6 +15,13 @@ in
>    options = {
>      services.xserver.windowManager.dwm = {
>        enable = mkEnableOption "dwm";
> +      extraSessionCommands = mkOption {
> +        default     = "";
> +        type        = types.lines;

have you run `nixfmt`?
```suggestion
        default = "";
        type = types.lines;
```
