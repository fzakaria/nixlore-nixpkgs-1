From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] extism-cli: 0.1.0 -> 0.3.8
Date: Sun, 31 Dec 2023 11:35:54 +0000
Message-ID: <277606.rc1438869152@nixpkgs.nixlore.dev>
In-Reply-To: <277606.patch.c387a33b18f9@nixpkgs.nixlore.dev>
References: <277606@nixpkgs.nixlore.dev> <277606.patch.c387a33b18f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277606#discussion_r1438869152
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/extism-cli/default.nix b/pkgs/development/tools/extism-cli/default.nix
> @@ -1,37 +1,29 @@
> [...]
>      owner = "extism";
>      repo = "cli";
> -    rev = "97935786166e82154266b82410028482800e6061";
> -    sha256 = "sha256-LRzXuZQt5h3exw43UXUwLVIhveYVFw/SQ2YtHI9ZnWc=";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-StMipPMLSQzrhWv0yoKkNiuHMRW7QIhmVZ/M27WDWrM=";
>    };
> +  modRoot = "./extism";

```suggestion

  modRoot = "./extism";
```
