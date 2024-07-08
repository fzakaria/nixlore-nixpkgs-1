From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 08 Jul 2024 15:37:41 +0000
Message-ID: <325541.rc1668871654@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1668790353@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1668790353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1668871654
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-syntax.nix b/pkgs/development/python-modules/python-fluent/fluent-syntax.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = tag;
> +    hash = "sha256-nULngwBG/ebICRDi6HMHBdT+r/oq6tbDL7C1iMZpMsA=";
> +  };
> +in
> +buildPythonPackage {
> +  pname = "fluent-syntax";
> +  inherit version;
> +  format = "setuptools";

It will not work since the project doesn't have `pyproject.toml` in the latest release tag yet.

See https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1659674323
