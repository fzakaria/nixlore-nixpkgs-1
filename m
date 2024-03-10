From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-cola: 4.5.0 -> 4.6.1
Date: Sun, 10 Mar 2024 23:29:49 +0000
Message-ID: <294807.rc1519010579@nixpkgs.nixlore.dev>
In-Reply-To: <294807.patch.06663e9c2bff@nixpkgs.nixlore.dev>
References: <294807@nixpkgs.nixlore.dev> <294807.patch.06663e9c2bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294807#discussion_r1519010579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-cola/default.nix b/pkgs/applications/version-management/git-cola/default.nix
> @@ -1,21 +1,31 @@
> [...]
> +, qt5
> +, gitUpdater
> +}:
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "git-cola";
> -  version = "4.5.0";
> +  version = "4.6.1";

```suggestion
  version = "4.6.1";  
  pyproject = true;

```
This usually gets placed near the beginning
