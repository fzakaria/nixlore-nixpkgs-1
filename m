From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Sun, 03 Nov 2024 21:45:30 +0000
Message-ID: <351902.rc1827073195@nixpkgs.nixlore.dev>
In-Reply-To: <351902.patch.27810f101855@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev> <351902.patch.27810f101855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#discussion_r1827073195
X-GitHub-Login: Scrumplex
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

Why was `refs/tags` removed?

```suggestion
    rev = "refs/tags/v${version}";
```
