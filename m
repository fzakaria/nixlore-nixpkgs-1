From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: drop outdated aliases
Date: Tue, 30 Jul 2024 09:27:59 +0000
Message-ID: <331017.rc1696644139@nixpkgs.nixlore.dev>
In-Reply-To: <331017.rc1696496375@nixpkgs.nixlore.dev>
References: <331017@nixpkgs.nixlore.dev> <331017.rc1696496375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331017#discussion_r1696644139
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
> @@ -1,18 +1,13 @@
> [...]
> -    mkRenamed "autoAddDriverRunpath" "pkgs.autoAddDriverRunpath"
> -      final.pkgs.autoAddDriverRunpath; # Added 2024-03-30
> -  autoAddOpenGLRunpathHook =
> -    mkRenamed "autoAddOpenGLRunpathHook" "pkgs.autoAddDriverRunpathHook"
> -      final.pkgs.autoAddDriverRunpath; # Added 2024-03-30
> -}
> +  # mkRenamed =
> +  #   oldName: newName: newPkg:

Don't want to do this, not arbitrary
