From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Mon, 14 Apr 2025 18:13:57 +0000
Message-ID: <394028.rc2042667446@nixpkgs.nixlore.dev>
In-Reply-To: <394028.rc2042615380@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.rc2042615380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2042667446
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -15,14 +15,84 @@ let
> [...]
>    options = {
>      programs.chromium = {
> -      enable = lib.mkEnableOption "policies for chromium based browsers like Chromium, Google Chrome or Brave";
> +      enable = lib.mkEnableOption "Enable Chrome or Chromium browser";
> +
> +      package = lib.mkOption {
> +        type = lib.types.package;
> +        default = null;

done :)
