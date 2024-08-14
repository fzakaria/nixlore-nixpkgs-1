From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Wed, 14 Aug 2024 22:06:44 +0000
Message-ID: <332612.rc1717601979@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1716005170@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1716005170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1717601979
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/package.nix b/pkgs/by-name/in/installShellFiles/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +let
> +  setupHook = makeSetupHook { name = "install-shell-files"; } (
> +    builtins.path {
> +      name = "install-shell-files-hook";
> +      path = ./setup-hook.sh;
> +      recursive = false;
> +      sha256 = "sha256-cLDb6u/2p82wecm4P9spdSDYvBWQv96DnUKXXdzAeYE=";
> +    }

I will remove.
Too much maintenance work.
