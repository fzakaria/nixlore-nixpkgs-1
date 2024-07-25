From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update kcl to version 0.9.3
Date: Thu, 25 Jul 2024 15:01:28 +0000
Message-ID: <327390.rc1691617311@nixpkgs.nixlore.dev>
In-Reply-To: <327390.patch.7201d9ce9e51@nixpkgs.nixlore.dev>
References: <327390@nixpkgs.nixlore.dev> <327390.patch.7201d9ce9e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327390#discussion_r1691617311
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kclvm_cli/package.nix b/pkgs/by-name/kc/kclvm_cli/package.nix
> @@ -1,30 +1,46 @@
> [...]
> -    hash = "sha256-ieGpuNkzT6AODZYUcEanb7Jpb+PXclnQ9KkdmlehK0o=";
> +    hash = "sha256-nk5oJRTBRj0LE2URJqno8AoZ+/342C2tEt8d6k2MAc8=";
>    };
>  
>    sourceRoot = "source/cli";
> -  cargoLock.lockFile = ./Cargo.lock;
> +
> +  cargoLock = {

You can delete `cargoLock` and regenerate `cargoHash` in this case.
