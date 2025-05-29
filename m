From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Thu, 29 May 2025 18:25:21 +0000
Message-ID: <411882.rc2114516095@nixpkgs.nixlore.dev>
In-Reply-To: <411882.patch.1f1123878fec@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev> <411882.patch.1f1123878fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#discussion_r2114516095
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/printrun/package.nix b/pkgs/by-name/pr/printrun/package.nix
> @@ -70,5 +66,6 @@ python3Packages.buildPythonApplication rec {
>      homepage = "https://github.com/kliment/Printrun";
>      license = licenses.gpl3Plus;
>      platforms = platforms.linux;
> +    changelog = "https://github.com/kliment/Printrun/releases/tag/printrun-${version}";

```suggestion
    changelog = "https://github.com/kliment/Printrun/releases/tag/${src.tag}";
```
