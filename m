From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.hmr_enabler: init at 0-unstable-2024-08-24
Date: Mon, 02 Sep 2024 11:53:49 +0000
Message-ID: <328634.c2324570482@nixpkgs.nixlore.dev>
In-Reply-To: <328634@nixpkgs.nixlore.dev>
References: <328634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328634#issuecomment-2324570482
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build fails for me with
> 
> ```
> Setting COMPOSER_ROOT_VERSION to 0-unstable-2024-08-24
> 
>                                                    
>   Command "build-local-repo-lock" is not defined.  
>                                                    
> 
> error: build of '/nix/store/79y87qc1nz17dxqklx2fcbnfmddqw0lw-hmr_enabler-0-unstable-2024-08-24-composer-repository.drv' on 'ssh-ng://roflmayr?&' failed: builder for '/nix/store/79y87qc1nz17dxqklx2fcbnfmddqw0lw-hmr_enabler-0-unstable-2024-08-24-composer-repository.drv' failed with exit code 1
> error: builder for '/nix/store/79y87qc1nz17dxqklx2fcbnfmddqw0lw-hmr_enabler-0-unstable-2024-08-24-composer-repository.drv' failed with exit code 1
> error: 1 dependencies of derivation '/nix/store/6d3306b6f796czia5cs426vn7pd2jn65-hmr_enabler-0-unstable-2024-08-24.drv' failed to build
> ```
> 
> (command: `nix-build -A nextcloud28Packages.apps.hmr_enabler`).

@drupol The unstable version string format doesn't seem to be supported by buildComposerProject. Whats the best way to fix this?
