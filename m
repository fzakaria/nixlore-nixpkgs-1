From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.lm-eval: init at 0.4.7 (plus its dependencies: word2number and tqdm-multiprocess)
Date: Wed, 29 Jan 2025 19:55:36 +0000
Message-ID: <375125.rc1934497146@nixpkgs.nixlore.dev>
In-Reply-To: <375125.patch.33f5f7a0e5bc@nixpkgs.nixlore.dev>
References: <375125@nixpkgs.nixlore.dev> <375125.patch.33f5f7a0e5bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375125#discussion_r1934497146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/word2number/default.nix b/pkgs/development/python-modules/word2number/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "word2number";
> +  version = "1.1";
> +  pyproject = true;
> +
> +  # Pull from github because pypi package doesn't include unit tests

```suggestion
```
not note worthy
