From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Mon, 04 Nov 2024 05:01:43 +0000
Message-ID: <351902.rc1827196277@nixpkgs.nixlore.dev>
In-Reply-To: <351902.rc1827073195@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.rc1827073195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827196277
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
> @@ -17,13 +17,13 @@
> [...]
> +  version = "1.38.10";
>  
>    src = fetchFromGitHub {
>      owner = "AcademySoftwareFoundation";
>      repo = "MaterialX";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-WzzsY1hOWwJEqT/ZRLIoZDfKNvx1Yf6aFhA3ZcSPx+s=";
> +    rev = "v${version}";

Because this is a direct revert of the update commit
