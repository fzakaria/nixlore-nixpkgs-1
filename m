From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_docker_24.0.5_=E2=86=92_25.0.3?=
Date: Fri, 16 Feb 2024 13:41:03 +0000
Message-ID: <288018.rc1492471547@nixpkgs.nixlore.dev>
In-Reply-To: <288018.rc1491734870@nixpkgs.nixlore.dev>
References: <288018@nixpkgs.nixlore.dev> <288018.rc1491734870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288018#discussion_r1492471547
X-GitHub-Login: vdemeester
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

@aikooo7 yeah because the version is set by the build itself. If you change a random character from the hashes and re-run the build, you'll see a failure (and the new hashes as well).
