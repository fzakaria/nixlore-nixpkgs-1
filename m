From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc-gtktheme: init at unstable-2022-17-17
Date: Fri, 05 Jan 2024 18:32:44 +0000
Message-ID: <278973.rc1443233316@nixpkgs.nixlore.dev>
In-Reply-To: <278973.patch.8a2b007d5e2d@nixpkgs.nixlore.dev>
References: <278973@nixpkgs.nixlore.dev> <278973.patch.8a2b007d5e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278973#discussion_r1443233316
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc-gtktheme/package.nix b/pkgs/by-name/la/labwc-gtktheme/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +, wrapGAppsHook
> +, unstableGitUpdater
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "labwc-gtktheme";
> +  version = "unstable-2022-17-17";
> +  format = "other";

IIRC nowadays it is  
```suggestion
  pyproject = false;
```
