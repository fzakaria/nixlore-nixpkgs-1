From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/technitium-dns-server: init module
Date: Wed, 03 Apr 2024 19:17:57 +0000
Message-ID: <298742.rc1550320563@nixpkgs.nixlore.dev>
In-Reply-To: <298742.patch.f126a02f2f68@nixpkgs.nixlore.dev>
References: <298742@nixpkgs.nixlore.dev> <298742.patch.f126a02f2f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298742#discussion_r1550320563
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/technitium-dns-server.nix b/nixos/modules/services/networking/technitium-dns-server.nix
> @@ -0,0 +1,130 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

Don't use top-level `with lib`, use `inherit` instead.
