From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pyhik: init at 0.3.2
Date: Sun, 06 Jul 2025 20:45:08 +0000
Message-ID: <422977.rc2188593638@nixpkgs.nixlore.dev>
In-Reply-To: <422977.patch.e39851567e35@nixpkgs.nixlore.dev>
References: <422977@nixpkgs.nixlore.dev> <422977.patch.e39851567e35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422977#discussion_r2188593638
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhik/default.nix b/pkgs/development/python-modules/pyhik/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "mezz64";
> +    repo = "pyHik";
> +    rev = "refs/tags/${version}";

```suggestion
    tag = version;
```
