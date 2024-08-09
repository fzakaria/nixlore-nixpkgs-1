From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-redis: init at 4.3.1
Date: Fri, 09 Aug 2024 14:08:43 +0000
Message-ID: <275738.rc1711541112@nixpkgs.nixlore.dev>
In-Reply-To: <275738.patch.d5b20477d301@nixpkgs.nixlore.dev>
References: <275738@nixpkgs.nixlore.dev> <275738.patch.d5b20477d301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275738#discussion_r1711541112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpp-redis/package.nix b/pkgs/by-name/cp/cpp-redis/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cmake
> +    pkg-config
> +  ];
> +  CFLAGS = "-D_GLIBCXX_USE_NANOSLEEP";
> +  patches = [
> +    ./01-fix-sleep_for.patch
> +  ];
> +

```suggestion
  patches = [
    ./01-fix-sleep_for.patch
  ];

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  CFLAGS = "-D_GLIBCXX_USE_NANOSLEEP";

```
