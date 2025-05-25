From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cs50: init at 9.4.0
Date: Sun, 25 May 2025 19:02:54 +0000
Message-ID: <410240.rc2106281427@nixpkgs.nixlore.dev>
In-Reply-To: <410240.patch.f84a5f1265bc@nixpkgs.nixlore.dev>
References: <410240@nixpkgs.nixlore.dev> <410240.patch.f84a5f1265bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410240#discussion_r2106281427
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cs50/default.nix b/pkgs/development/python-modules/cs50/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "cs50";
> +    repo = "python-cs50";
> +    tag = "v${version}";
> +    hash = "sha256-g7ws5ikzLt2ciS0QTPTJDRAqePyYPDCYIpJuwnWHJNQ=";
> +  };

```suggestion
  src = fetchPypi {
    inherit pname version;
    hash = "sha256-1KGHbo+pVwA+vw2I6aha9s53USO/3tcUgMF+yPv8YSk=";
  };
```
