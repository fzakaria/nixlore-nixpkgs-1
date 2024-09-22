From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nix 2.24 upgrade
Date: Sun, 22 Sep 2024 07:05:24 +0000
Message-ID: <343655.rc1769887986@nixpkgs.nixlore.dev>
In-Reply-To: <343655.patch.9a94e073bfc3@nixpkgs.nixlore.dev>
References: <343655@nixpkgs.nixlore.dev> <343655.patch.9a94e073bfc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343655#discussion_r1769887986
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -147,8 +147,9 @@ let
>              grep -v 'nix-${pkg.version}$' <<< "$paths"
>              echo
>              echo "Fix it by running in nixpkgs:"
> -            echo
>              echo "curl https://releases.nixos.org/nix/nix-${pkg.version}/fallback-paths.nix >nixos/modules/installer/tools/nix-fallback-paths.nix"
> +            echo "Or go to the current maintainance branch on https://hydra.nixos.org/project/nix to get the latest eval of nix and run:"
> +            echo "nixos/modules/installer/tools/update-fallback-paths.py <hydra-eval-id>"

I added this as a learning from the post-mortem in the nix bump: https://discourse.nixos.org/t/nar-unpacking-vulnerability-post-mortem/52301
