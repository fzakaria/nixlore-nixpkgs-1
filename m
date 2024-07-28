From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.python-hglib: Remove nose dependency; modernize
Date: Sun, 28 Jul 2024 23:01:02 +0000
Message-ID: <330739.rc1694354030@nixpkgs.nixlore.dev>
In-Reply-To: <330739.patch.ea02102a7c0f@nixpkgs.nixlore.dev>
References: <330739@nixpkgs.nixlore.dev> <330739.patch.ea02102a7c0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330739#discussion_r1694354030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -8,43 +8,39 @@
> [...]
>      inherit version;
> -    hash = "sha256-OL59Tg+rD4M0DjQnkU4IqGMcf6sIioxg6bVDyrbqgww=";
> +    hash = "sha256-tI1kMCn7gksLdq2ytKAOiKSd5OxHmsnFrdUsUR6b5IE=";
>    };
>  
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "pytest-runner" "" \

```suggestion
      --replace "pytest-runner" ""
```
