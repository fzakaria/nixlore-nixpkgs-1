From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Sat, 29 Jun 2024 16:34:26 +0000
Message-ID: <313671.rc1659892443@nixpkgs.nixlore.dev>
In-Reply-To: <313671.rc1659230691@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev> <313671.rc1659230691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#discussion_r1659892443
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +, pkgs
> +, lib
> +, ...
> +}: let
> +  cfg = config.services.suricata;
> +  pkg = cfg.package;
> +  yaml = pkgs.formats.yaml { };
> +  inherit (lib) mkOption types;

Fixed
