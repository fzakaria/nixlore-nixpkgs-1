From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 29 Aug 2024 16:52:15 +0000
Message-ID: <333225.rc1736711694@nixpkgs.nixlore.dev>
In-Reply-To: <333225.patch.e386e8097450@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.patch.e386e8097450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1736711694
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-themer/default.nix b/pkgs/development/python-modules/flask-themer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "2.0.0";
> +  pyproject = true;
> +
> +  # Pypi tarball doesn't contain tests/
> +  src = fetchFromGitHub {
> +    owner = "TkTech";
> +    repo = "flask-themer";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
