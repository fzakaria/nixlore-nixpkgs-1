From: "mzacho" <mzacho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/services/mail: add protonmail-bridge service
Date: Tue, 06 Aug 2024 06:03:12 +0000
Message-ID: <332593.rc1704954959@nixpkgs.nixlore.dev>
In-Reply-To: <332593.rc1704722398@nixpkgs.nixlore.dev>
References: <332593@nixpkgs.nixlore.dev> <332593.rc1704722398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332593#discussion_r1704954959
X-GitHub-Login: mzacho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/protonmail-bridge.nix b/nixos/modules/services/mail/protonmail-bridge.nix
> @@ -0,0 +1,45 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

fixed
