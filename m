From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mlx: 0.21.1 -> 0.26.3
Date: Thu, 12 Jun 2025 19:16:12 +0000
Message-ID: <410209.rc2143450885@nixpkgs.nixlore.dev>
In-Reply-To: <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
References: <410209@nixpkgs.nixlore.dev> <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410209#discussion_r2143450885
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -1,94 +1,164 @@
> [...]
> +    hash = "sha256-15FvyPOFqTOr5vdWQoPnZz+mYH919++EtghjozDlnSA=";
>    };
>    nlohmann_json = fetchFromGitHub {
>      owner = "nlohmann";
>      repo = "json";
>      rev = "v3.11.3";
>      hash = "sha256-7F0Jon+1oWL7uqet5i1IgHX0fUw/+z0QwEcA3zs5xHg=";
>    };

```suggestion
```

Since all we need is the source, and there's a matching package in nixpkgs, we can just use the package.
