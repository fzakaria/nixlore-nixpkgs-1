From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiogram: 3.19.0 -> 3.20.0.post0
Date: Sat, 03 May 2025 11:55:11 +0000
Message-ID: <403421.rc2072381120@nixpkgs.nixlore.dev>
In-Reply-To: <403421.rc2070817932@nixpkgs.nixlore.dev>
References: <403421@nixpkgs.nixlore.dev> <403421.rc2070817932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403421#discussion_r2072381120
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
> @@ -76,18 +76,12 @@ buildPythonPackage rec {
> [...]
> -
>    pythonImportsCheck = [ "aiogram" ];
>  
> -  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +    ignoredVersions = "4.1";
> +  };

So, you are suggesting this instead?

```suggestion
```
