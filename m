From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Mon, 07 Apr 2025 08:19:54 +0000
Message-ID: <355716.rc2030706197@nixpkgs.nixlore.dev>
In-Reply-To: <355716.rc2024000777@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.rc2024000777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2030706197
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,260 @@
> [...]
> +
> +      package = lib.mkPackageOption pkgs "alist" { };
> +
> +      settings = lib.mkOption {
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;
> +          options = {
> +            jwt_secret = lib.mkOption {

Done in the `apply` field in settings option.
