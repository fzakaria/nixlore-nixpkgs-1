From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: remove myself from "code ownership" and 2.3 maintenance
Date: Thu, 30 May 2024 13:22:11 +0000
Message-ID: <314065.rc1620708537@nixpkgs.nixlore.dev>
In-Reply-To: <314065.patch.bf7ddf86e490@nixpkgs.nixlore.dev>
References: <314065@nixpkgs.nixlore.dev> <314065.patch.bf7ddf86e490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314065#discussion_r1620708537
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

I think this only creates confusion. Since the github UI, will state that you are the code owner after all, even you are not and no one checks this file. I am sure you can find a different way to follow changes here i.e. email filter.

```suggestion
pkgs/tools/package-management/nix/                    @ma27
nixos/modules/installer/tools/nix-fallback-paths.nix  @ma27
```
