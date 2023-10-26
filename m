From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goss: init
Date: Thu, 26 Oct 2023 18:15:18 +0000
Message-ID: <263335.rc1373570228@nixpkgs.nixlore.dev>
In-Reply-To: <263335.patch.3a2d3bc3d82b@nixpkgs.nixlore.dev>
References: <263335@nixpkgs.nixlore.dev> <263335.patch.3a2d3bc3d82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263335#discussion_r1373570228
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/goss.nix b/nixos/modules/services/monitoring/goss.nix
> @@ -0,0 +1,73 @@
> [...]
> +let
> +  cfg = config.services.goss;
> +
> +  settingsFormat = pkgs.formats.yaml { };
> +  configFile = settingsFormat.generate "goss.yaml" cfg.settings;
> +
> +in {
> +  meta.maintainers = [ lib.maintainers.anthonyroussel ];

Please add `meta.doc`
