From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weblate: 5.6.2 -> 5.7
Date: Thu, 29 Aug 2024 01:58:33 +0000
Message-ID: <334849.rc1735470981@nixpkgs.nixlore.dev>
In-Reply-To: <334849.patch.6689275de85c@nixpkgs.nixlore.dev>
References: <334849@nixpkgs.nixlore.dev> <334849.patch.6689275de85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334849#discussion_r1735470981
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyrtranslit/default.nix b/pkgs/development/python-modules/cyrtranslit/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pyproject = true;
> +
> +  # Pypi tarball doesn't contain tests/
> +  src = fetchFromGitHub {
> +    owner = "opendatakosovo";
> +    repo = "cyrillic-transliteration";
> +    rev = "v${version}";
> +    sha256 = "sha256-t8UTOmjGqjmxU7+Po0/HmOPWAvcgZibaUC9dMlttA/0=";

```suggestion
    hash = "sha256-t8UTOmjGqjmxU7+Po0/HmOPWAvcgZibaUC9dMlttA/0=";
```
