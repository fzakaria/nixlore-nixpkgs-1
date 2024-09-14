From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sat, 14 Sep 2024 21:26:20 +0000
Message-ID: <330708.rc1759827784@nixpkgs.nixlore.dev>
In-Reply-To: <330708.rc1749703443@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.rc1749703443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1759827784
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,199 @@
> [...]
> +           > $out
> +      '';
> +in
> +{
> +  options.services.collabora-online = {
> +    enable = lib.mkEnableOption "collabora-online";
> +
> +    package = lib.mkPackageOption pkgs "collabora-online" { };

Fixed.
