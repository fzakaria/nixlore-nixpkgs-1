From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 04 Sep 2024 09:15:30 +0000
Message-ID: <332699.rc1743369424@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742724557@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742724557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1743369424
X-GitHub-Login: eljamm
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

What do you mean here exactly?
