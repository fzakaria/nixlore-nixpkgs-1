From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unhide-gui: init at 20220611
Date: Sat, 20 Jul 2024 17:11:01 +0000
Message-ID: <328578.rc1685504837@nixpkgs.nixlore.dev>
In-Reply-To: <328578.patch.c9ea1b965605@nixpkgs.nixlore.dev>
References: <328578@nixpkgs.nixlore.dev> <328578.patch.c9ea1b965605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328578#discussion_r1685504837
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unhide-gui/package.nix b/pkgs/by-name/un/unhide-gui/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  lib,
> +  python3Packages,
> +  python3,
> +  unhide,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "unhide";

```suggestion
  pname = "unhide-gui";
```
It should match top-level.
