From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: 2.8 -> 2.8.1
Date: Fri, 26 Jan 2024 23:29:49 +0000
Message-ID: <283733.rc1468236013@nixpkgs.nixlore.dev>
In-Reply-To: <283733.patch.3d745e6ce993@nixpkgs.nixlore.dev>
References: <283733@nixpkgs.nixlore.dev> <283733.patch.3d745e6ce993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283733#discussion_r1468236013
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -16,17 +16,17 @@
> [...]
> +    rev = "v2.8";
>      hash = "sha256-xuNcWt3Wnh3WlYe6pB4dvP3PY9S5ghL9QQombGn8iyY=";
>    };
>    craftos2-rom = fetchFromGitHub {
>      owner = "McJack123";
>      repo = "craftos2-rom";
> -    rev = "v${version}";
> +    rev = "v2.8";

Any reason we can't use 2.8.1 release?
https://github.com/MCJack123/craftos2-rom/releases/tag/v2.8.1
