From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:53:30 +0000
Message-ID: <333225.rc1736715008@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.4cba155cc2bf@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.4cba155cc2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736715008
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-webtest/default.nix b/pkgs/development/python-modules/flask-webtest/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "0.1.4";
> +  pyproject = true;
> +
> +  # Pypi tarball doesn't include version.py
> +  src = fetchFromGitHub {
> +    owner = "level12";
> +    repo = "flask-webtest";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
