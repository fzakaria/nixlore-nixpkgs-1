From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autogluon: init at version 1.1.1
Date: Fri, 06 Sep 2024 11:52:57 +0000
Message-ID: <340011.rc1746996342@nixpkgs.nixlore.dev>
In-Reply-To: <340011.r2286075855@nixpkgs.nixlore.dev>
References: <340011@nixpkgs.nixlore.dev> <340011.r2286075855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340011#discussion_r1746996342
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autogluon/package.nix b/pkgs/by-name/au/autogluon/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +}:
> +
> +# Build a Python application using the buildPythonApplication function from python3Packages
> +python3Packages.buildPythonApplication rec {
> +  pname = "autogluon";
> +  version = "1.1.1";
> +
> +  # Fetch the source code from GitHub

```suggestion

```
Obviously
