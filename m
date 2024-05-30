From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove myself from "code ownership" and 2.3 maintenance
Date: Thu, 30 May 2024 14:10:13 +0000
Message-ID: <314065.rc1620802557@nixpkgs.nixlore.dev>
In-Reply-To: <314065.rc1620708537@nixpkgs.nixlore.dev>
References: <314065@nixpkgs.nixlore.dev> <314065.rc1620708537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314065#discussion_r1620802557
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -67,6 +67,9 @@
>  /nixos/lib/make-disk-image.nix                 @raitobezarius
>  
>  # Nix, the package manager
> +# @raitobezarius is not "code owner", but is listed here to be notified of changes
> +# pertaining to the Nix package manager.
> +# i.e. no authority over those files.
>  pkgs/tools/package-management/nix/                    @raitobezarius @ma27
>  nixos/modules/installer/tools/nix-fallback-paths.nix  @raitobezarius @ma27

Something like `subject =~ /^(nix|nixVersions.*):/`. But anyway. This is not the hill I would die on. Do you as you wish. I just find the outcome suboptimal.
