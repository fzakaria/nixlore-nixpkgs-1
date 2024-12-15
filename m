From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twilight-kde: init at 0-unstable-2023-03-10
Date: Sun, 15 Dec 2024 16:13:53 +0000
Message-ID: <340903.rc1885753362@nixpkgs.nixlore.dev>
In-Reply-To: <340903.patch.d4be6fd79c24@nixpkgs.nixlore.dev>
References: <340903@nixpkgs.nixlore.dev> <340903.patch.d4be6fd79c24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340903#discussion_r1885753362
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twilight-kde/package.nix b/pkgs/by-name/tw/twilight-kde/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  unstableGitUpdater,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "twilight-kde";
> +  version = "0-unstable-2023-03-10";

Probably a timezone issue, but I think this should be:

```suggestion
  version = "0-unstable-2023-03-09";
```
