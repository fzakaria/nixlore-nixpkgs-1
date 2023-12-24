From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tmux-sessionizer: 0.2.3 -> 0.3.0
Date: Sun, 24 Dec 2023 13:45:56 +0000
Message-ID: <276032.rc1435828651@nixpkgs.nixlore.dev>
In-Reply-To: <276032.rc1435698419@nixpkgs.nixlore.dev>
References: <276032@nixpkgs.nixlore.dev> <276032.rc1435698419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276032#discussion_r1435828651
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -5,20 +5,32 @@
> [...]
>  
> -  cargoHash = "sha256-Jq4wpSKo5kq6xSr/qRPlMy9QREUHQ33oQgXrvKi25lM=";
> +  cargoHash = "sha256-lZi72OJ+AnnLxf/zxwAERfy1oW8dE8bGF8hFwwrUXqE=";
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = tmux-sessionizer;
> +    command = "${mainProgram} --version";
> +    inherit version;

TIL...
