From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: expose script as top level package
Date: Sat, 07 Sep 2024 15:46:14 +0000
Message-ID: <340162.rc1748475394@nixpkgs.nixlore.dev>
In-Reply-To: <340162.patch.567bd7c6a61c@nixpkgs.nixlore.dev>
References: <340162@nixpkgs.nixlore.dev> <340162.patch.567bd7c6a61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340162#discussion_r1748475394
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/package.nix b/pkgs/by-name/au/auto-patchelf/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  python3,
> +}:
> +
> +python3.pkgs.buildPythonApplication {

```suggestion
python3Packages.buildPythonApplication {
```
