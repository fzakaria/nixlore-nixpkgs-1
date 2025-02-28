From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.angr: 9.2.141 -> 9.2.144
Date: Fri, 28 Feb 2025 19:10:25 +0000
Message-ID: <385864.rc1975898215@nixpkgs.nixlore.dev>
In-Reply-To: <385864.patch.0ba7a1b3de52@nixpkgs.nixlore.dev>
References: <385864@nixpkgs.nixlore.dev> <385864.patch.0ba7a1b3de52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385864#discussion_r1975898215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydemumble/default.nix b/pkgs/development/python-modules/pydemumble/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "pydemumble";
> +    tag = "v${version}";
> +    hash = "sha256-JAUMTOYGHu64L0zLK2dzf0poHrGGiE29WoAR5kRsR+s=";
> +    fetchSubmodules = true;
> +  };
> +
> +  build-system = [
> +    nanobind

Ar you sure where are using this and not the submodule?
