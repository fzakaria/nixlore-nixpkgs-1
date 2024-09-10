From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 10 Sep 2024 12:01:14 +0000
Message-ID: <332699.rc1751816250@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742724557@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742724557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1751816250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/module.nix b/nixos/modules/services/libeufin/module.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pkgs,
> +  config,
> +  ...
> +}:
> +
> +let
> +  settingsFormat = pkgs.formats.ini { };
> +  this = config.services.libeufin;

Rolled up as in the commit should be merged with a previous one as it is a fixup commit.
