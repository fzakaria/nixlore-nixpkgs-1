From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xdot: 1.3 -> 1.4
Date: Fri, 16 Aug 2024 08:46:58 +0000
Message-ID: <329455.rc1719552884@nixpkgs.nixlore.dev>
In-Reply-To: <329455.patch.a19c1f8a60ee@nixpkgs.nixlore.dev>
References: <329455@nixpkgs.nixlore.dev> <329455.patch.a19c1f8a60ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329455#discussion_r1719552884
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -10,29 +10,38 @@
> [...]
>      owner = "jrfonseca";
>      repo = "xdot.py";
>      rev = version;
> -    hash = "sha256-0UfvN7z7ThlFu825h03Z5Wur9zbiUpvD5cb5gcIhQQI=";
> +    hash = "sha256-fkO1bINRkCCzVRrQg9+vIODbN+bpXq2OHBKkzzZUZNA=";
>    };
>  
> +  build-system = [ python3Packages.setuptools ];

```suggestion
  build-system = [ setuptools ];
```
