From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] interactive-html-bom: init at 9.2.0
Date: Fri, 07 Mar 2025 20:36:56 +0000
Message-ID: <387628.rc1985675942@nixpkgs.nixlore.dev>
In-Reply-To: <387628.patch.8bf6e7903def@nixpkgs.nixlore.dev>
References: <387628@nixpkgs.nixlore.dev> <387628.patch.8bf6e7903def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387628#discussion_r1985675942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interactive-html-bom/package.nix b/pkgs/by-name/in/interactive-html-bom/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  kicad-small,
> +  lib,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "interactiveHtmlBom";

```suggestion
  pname = "interactive-html-bom";
```
