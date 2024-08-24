From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Sat, 24 Aug 2024 02:08:46 +0000
Message-ID: <332612.rc1729659469@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1715980748@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1715980748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1729659469
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/package.nix b/pkgs/by-name/in/installShellFiles/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +# Documentation can be found at:
> +# - doc/hooks/installShellFiles.section.md at the root of Nixpkgs repo
> +# - setup-hook.sh (with usage examples)
> +
> +let
> +  setupHook = makeSetupHook { name = "install-shell-files"; } (

I will try to reproduce it.
