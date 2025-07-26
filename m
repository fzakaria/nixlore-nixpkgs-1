From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.coinbase-advanced-py: init at 1.8.2
Date: Sat, 26 Jul 2025 22:21:48 +0000
Message-ID: <423387.rc2233301472@nixpkgs.nixlore.dev>
In-Reply-To: <423387.patch.1775ff17f804@nixpkgs.nixlore.dev>
References: <423387@nixpkgs.nixlore.dev> <423387.patch.1775ff17f804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423387#discussion_r2233301472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coinbase-advanced-py/default.nix b/pkgs/development/python-modules/coinbase-advanced-py/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "coinbase-advanced-py";
> +  version = "1.8.2";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +

```suggestion
```
we have no older python than 3.12 that is currently generally supported
