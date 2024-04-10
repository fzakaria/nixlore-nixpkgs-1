From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Wed, 10 Apr 2024 14:32:24 +0000
Message-ID: <301416.rc1559558724@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1552478420@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1552478420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1559558724
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/default.nix b/pkgs/development/cuda-modules/setup-hooks/mark-for-cudatoolkit-root/default.nix
> @@ -0,0 +1,7 @@
> +# Internal hook, used by cudatoolkit and cuda redist packages
> +# to accommodate automatic CUDAToolkit_ROOT construction
> +{ makeSetupHook }:
> +makeSetupHook {
> +  name = "mark-for-cudatoolkit-root";
> +  substitutions.logFromSetupHook = ../utilities/log-from-setup-hook.sh;

Moved to #302694
