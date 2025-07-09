From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] omenrgb: init at rebase-16.5
Date: Wed, 09 Jul 2025 11:12:08 +0000
Message-ID: <423745.rc2194742501@nixpkgs.nixlore.dev>
In-Reply-To: <423745.rc2194688168@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev> <423745.rc2194688168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745#discussion_r2194742501
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/omenrgb.nix b/nixos/modules/hardware/omenrgb.nix
> @@ -0,0 +1,39 @@
> [...]
> +    environment = {
> +      systemPackages = [
> +        cfg.package
> +        pkgs.gtk3
> +      ];
> +
> +      variables = {
> +        GSETTINGS_SCHEMA_DIR = "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}/glib-2.0/schemas";

Thank you! That makes so much more sense
