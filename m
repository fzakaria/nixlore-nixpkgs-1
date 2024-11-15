From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pycardano: 0.11.1 -> 0.12.0
Date: Fri, 15 Nov 2024 12:44:10 +0000
Message-ID: <352776.rc1843708010@nixpkgs.nixlore.dev>
In-Reply-To: <352776.patch.ba113f1827af@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev> <352776.patch.ba113f1827af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776#discussion_r1843708010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blockfrost-python/default.nix b/pkgs/development/python-modules/blockfrost-python/default.nix
> @@ -20,6 +20,14 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/blockfrost/blockfrost-python/commit/02fdc67ff6d1333c0855e740114585852bbfa0bc.patch?full_index=1";
> +      hash = "sha256-070tnWxOnVNsCYXmBFo39JUgQDqphdpqx3A9OIuC94U=";
> +    })
> +  ];
> +
>    propagatedBuildInputs = [
>      requests
>      setuptools

```suggestion
  build-system = [
    setuptools
  ];

  dependencies = [
    requests
```
