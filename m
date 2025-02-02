From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fittrackee: 0.8.12 -> 0.9.1
Date: Sun, 02 Feb 2025 22:18:09 +0000
Message-ID: <378955.rc1938594407@nixpkgs.nixlore.dev>
In-Reply-To: <378955.patch.a0cdf6f14ae8@nixpkgs.nixlore.dev>
References: <378955@nixpkgs.nixlore.dev> <378955.patch.a0cdf6f14ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378955#discussion_r1938594407
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -1,60 +1,39 @@
> [...]
>      "pytz"
>      "sqlalchemy"
> -    "ua-parser"
>    ];
>  
>    dependencies =
> -    with python.pkgs;
> +    with python3.pkgs;

```suggestion
    with python3Packages;
```
