From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: init module
Date: Tue, 20 May 2025 12:31:25 +0000
Message-ID: <407981.rc2097845293@nixpkgs.nixlore.dev>
In-Reply-To: <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
References: <407981@nixpkgs.nixlore.dev> <407981.patch.d59ac790fd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407981#discussion_r2097845293
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,145 @@
> [...]
> +  utils,
> +  ...
> +}:
> +let
> +  cfg = config.services.filebrowser;
> +  inherit (lib) types;
> +  format = pkgs.formats.json { };
> +  stateDir = "filebrowser";

I think this can be removed, there's no need of it. Same for next line.
