From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: expose script as top level package
Date: Sun, 08 Sep 2024 01:30:19 +0000
Message-ID: <340162.rc1749029489@nixpkgs.nixlore.dev>
In-Reply-To: <340162.patch.567bd7c6a61c@nixpkgs.nixlore.dev>
References: <340162@nixpkgs.nixlore.dev> <340162.patch.567bd7c6a61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340162#discussion_r1749029489
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-patchelf/package.nix b/pkgs/by-name/au/auto-patchelf/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  lib,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "auto-patchelf";
> +  version = "0-unstable-2024-08-14";
> +  format = "other";

```suggestion
  pyproject = false;
```
