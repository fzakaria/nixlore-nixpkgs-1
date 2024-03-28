From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Thu, 28 Mar 2024 11:13:21 +0000
Message-ID: <299618.rc1542726063@nixpkgs.nixlore.dev>
In-Reply-To: <299618.rc1542268732@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.rc1542268732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1542726063
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/dub-to-nix/default.nix b/pkgs/build-support/dlang/dub-to-nix/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    coreutils
> +    gnugrep
> +    jq
> +    nix
> +  ];
> +in
> +writeShellScriptBin "dub-to-nix" ''
> +  set -euo pipefail

Much cleaner, thanks :)
