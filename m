From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overturemaps: init at 0.9.0
Date: Fri, 30 Aug 2024 15:29:15 +0000
Message-ID: <338317.rc1738939107@nixpkgs.nixlore.dev>
In-Reply-To: <338317.patch.9cd5ad85f5b7@nixpkgs.nixlore.dev>
References: <338317@nixpkgs.nixlore.dev> <338317.patch.9cd5ad85f5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338317#discussion_r1738939107
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +python3Packages.buildPythonPackage rec {
> +  pname = "overturemaps";
> +  version = "0.9.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-JsgufE8Xmw7xXVypM+g3Vjmf5fL/FQRxddGSpQ762PQ=";

```suggestion
    hash = "sha256-JsgufE8Xmw7xXVypM+g3Vjmf5fL/FQRxddGSpQ762PQ=";
```
