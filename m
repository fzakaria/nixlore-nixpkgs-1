From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 27 Jun 2025 15:20:07 +0000
Message-ID: <418507.rc2172273301@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.7f4d0b069c54@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.7f4d0b069c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2172273301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  lib,
> +  fetchzip,
> +  stdenv,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +}:
> +let
> +  version = "26780de81b8c14d48fe8d757c642086f2af2a66b";

```suggestion
  rev = "26780de81b8c14d48fe8d757c642086f2af2a66b";
```
