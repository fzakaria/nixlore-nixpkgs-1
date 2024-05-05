From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zx: 7.2.3 -> 8.1.2
Date: Sun, 05 May 2024 11:05:20 +0000
Message-ID: <309121.rc1590279844@nixpkgs.nixlore.dev>
In-Reply-To: <309121.rc1590240358@nixpkgs.nixlore.dev>
References: <309121@nixpkgs.nixlore.dev> <309121.rc1590240358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309121#discussion_r1590279844
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zx/default.nix b/pkgs/tools/system/zx/default.nix
> @@ -1,20 +1,24 @@
> [...]
> -    hash = "sha256-YMfecNazmL8J+f80FdIRvr2upQ7VgXSkQQnm8z0Swhw=";
> +    hash = "sha256-ubf9D8teROF+Hn0EVlpJI4U8QCdhs1fZSDfzF9zrppE=";
>    };
>  
> -  npmDepsHash = "sha256-ywNd2LGjM35ecW4dnj0oNwdSX2CRy8i9OGKPIdI0UEQ=";
> +  npmDepsHash = "sha256-nE+Fo6uQnFsAJmqW/gDS/kr2llhxMgTVHZUomK5CS/s=";
> +
> +  ESBUILD_BINARY_PATH = "${lib.getExe esbuild}";

Leftovers from a rewrite, not sure how I missed that 🙃 Thank you so much for reviewing the PR, will resolve when I get to my laptop!
