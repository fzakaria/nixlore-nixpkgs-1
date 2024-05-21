From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.7
Date: Tue, 21 May 2024 19:45:47 +0000
Message-ID: <311178.rc1608872842@nixpkgs.nixlore.dev>
In-Reply-To: <311178.patch.b37cdd336596@nixpkgs.nixlore.dev>
References: <311178@nixpkgs.nixlore.dev> <311178.patch.b37cdd336596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311178#discussion_r1608872842
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  groff
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "cppman";
> +  version = "unstable-2024-02-15";

```suggestion
  version = "0-unstable-2024-02-15";
```
[See `pkgs/README.md` for more info about the version format](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming)
