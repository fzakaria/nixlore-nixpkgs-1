From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove myself from "code ownership" and 2.3 maintenance
Date: Fri, 31 May 2024 13:02:07 +0000
Message-ID: <314065.rc1622388477@nixpkgs.nixlore.dev>
In-Reply-To: <314065.rc1620708537@nixpkgs.nixlore.dev>
References: <314065@nixpkgs.nixlore.dev> <314065.rc1620708537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314065#discussion_r1622388477
X-GitHub-Login: RaitoBezarius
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

Well, I am all in favor of a better solution but I don't want to find myself engineering a solution _right now_, so this outcome may be suboptimal but I am also very willing to change it later.
