From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: give advice on how to retain source tarball
Date: Wed, 30 Oct 2024 14:29:02 +0000
Message-ID: <350475.rc1822759824@nixpkgs.nixlore.dev>
In-Reply-To: <350475.rc1822724982@nixpkgs.nixlore.dev>
References: <350475@nixpkgs.nixlore.dev> <350475.rc1822724982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350475#discussion_r1822759824
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
> @@ -70,6 +70,15 @@ let
>        nix-prefetch-url file://\''$HOME/Downloads/factorio_\''${releaseType}_x64_\''${version}.tar.xz --name factorio_\''${releaseType}_x64-\''${version}.tar.xz
>  
>      Note the ultimate "_" is replaced with "-" in the --name arg!
> +
> +    If you go this route you might want to tell nix to explicitly hold on to the
> +    source tarball. Otherwise it could get GC'd from the nix store and you'd

did you miss the nix in the previous line, intend me to change both, or are you drawing a deliberate distinction between the program `nix` in lowercase and the project `Nix` in uppercase or something?
