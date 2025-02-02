From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fittrackee: 0.8.12 -> 0.9.1
Date: Sun, 02 Feb 2025 22:17:59 +0000
Message-ID: <378955.rc1938594366@nixpkgs.nixlore.dev>
In-Reply-To: <378955.patch.a0cdf6f14ae8@nixpkgs.nixlore.dev>
References: <378955@nixpkgs.nixlore.dev> <378955.patch.a0cdf6f14ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378955#discussion_r1938594366
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -1,60 +1,39 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-knhXFhBb11KWidw6ym8EdZJJ9CDSU4TarupegYJx94A=";
> +    hash = "sha256-ZWSlJijW8vNuUtCHhEhmZPcEygcRrtHQUOQQKZdf868=";
>    };
>  
>    build-system = [
> -    python.pkgs.poetry-core
> +    python3.pkgs.poetry-core

```suggestion
    python3Packages.poetry-core
```
