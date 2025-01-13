From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/readeck + nixos/readeck: init
Date: Mon, 13 Jan 2025 09:50:33 +0000
Message-ID: <370354.rc1912921218@nixpkgs.nixlore.dev>
In-Reply-To: <370354.patch.0be7395f95ef@nixpkgs.nixlore.dev>
References: <370354@nixpkgs.nixlore.dev> <370354.patch.0be7395f95ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370354#discussion_r1912921218
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/readeck.nix b/nixos/modules/services/web-apps/readeck.nix
> @@ -0,0 +1,91 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +
> +with lib;

We usually do not add this prefix any more, would it be possible to only import what's needed ?
