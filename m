From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_docker_24.0.5_=E2=86=92_25.0.3?=
Date: Thu, 15 Feb 2024 22:19:22 +0000
Message-ID: <288018.rc1491734870@nixpkgs.nixlore.dev>
In-Reply-To: <288018.patch.78c147ead8be@nixpkgs.nixlore.dev>
References: <288018@nixpkgs.nixlore.dev> <288018.patch.78c147ead8be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288018#discussion_r1491734870
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -282,8 +282,8 @@ rec {
> [...]
>    };
>  
> -  docker_24 = callPackage dockerGen rec {
> -    version = "24.0.5";
> +  docker_25 = callPackage dockerGen rec {
> +    version = "25.0.3";
>      cliRev = "v${version}";
>      cliHash = "sha256-u1quVGTx/p8BDyRn33vYyyuE5BOhWMnGQ5uVX0PZ5mg=";

No hash update ?!
