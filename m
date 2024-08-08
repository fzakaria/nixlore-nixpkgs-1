From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.19.0 -> 0.20.0
Date: Thu, 08 Aug 2024 01:14:09 +0000
Message-ID: <333040.rc1708313587@nixpkgs.nixlore.dev>
In-Reply-To: <333040.rc1708294164@nixpkgs.nixlore.dev>
References: <333040@nixpkgs.nixlore.dev> <333040.rc1708294164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333040#discussion_r1708313587
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jujutsu/default.nix b/pkgs/applications/version-management/jujutsu/default.nix
> @@ -19,20 +19,21 @@
> [...]
>  
> -  cargoHash = "sha256-9SYjC3xL8OGGT56Q/yhH1oWeRT0Z956Yms6DGvCzlUY=";
> +  cargoHash = "sha256-dRbOTxlFXfmeHUKH2UeN84OwlQ1urCND/Nfk9vSeLwA=";
>  
>    cargoBuildFlags = [ "--bin" "jj" ]; # don't install the fake editors
>    useNextest = false; # nextest is the upstream integration framework, but is problematic for test skipping
>    ZSTD_SYS_USE_PKG_CONFIG = "1";    # disable vendored zlib
> +  LIBGIT2_NO_VENDOR = "1"; # disable vendored libgit2

Oh, nevermind, I completely read this backwards for some reason. That's my fault. :)
