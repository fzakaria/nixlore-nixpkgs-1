From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.lm-eval: init at 0.4.7 (plus its dependencies: word2number and tqdm-multiprocess)
Date: Wed, 29 Jan 2025 19:55:59 +0000
Message-ID: <375125.rc1934497581@nixpkgs.nixlore.dev>
In-Reply-To: <375125.patch.3904ee40f63e@nixpkgs.nixlore.dev>
References: <375125@nixpkgs.nixlore.dev> <375125.patch.3904ee40f63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375125#discussion_r1934497581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tqdm-multiprocess/default.nix b/pkgs/development/python-modules/tqdm-multiprocess/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage {
> +  pname = "tqdm-multiprocess";
> +  version = "0.0.11";
> +  pyproject = true;
> +
> +  # Pypi package doesn't include requirements file and fails to install

```suggestion
```
