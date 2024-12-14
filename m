From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Sat, 14 Dec 2024 10:06:23 +0000
Message-ID: <365111.rc1885009138@nixpkgs.nixlore.dev>
In-Reply-To: <365111.patch.4b19ae18cc59@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.patch.4b19ae18cc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1885009138
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # There is a pyproject.toml, but we want to dynamically link zstd, which can
> +  # only be done through a setup.py argument
> +  pyproject = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "Rogdham";
> +    repo = "pyzstd";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
