From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Sun, 19 Jan 2025 09:46:24 +0000
Message-ID: <374461.rc1921513557@nixpkgs.nixlore.dev>
In-Reply-To: <374461.patch.82ffb11a67fb@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev> <374461.patch.82ffb11a67fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#discussion_r1921513557
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  build-system = [
> +    ctypesgen
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    pdfium-binaries
> +  ];

```suggestion
  propagatedBuildInputs = [
    pdfium-binaries
  ];
```
`pdfium-binaries` is not a python library.
