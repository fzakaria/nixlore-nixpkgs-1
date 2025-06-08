From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cddlparser: init at 0.5.0
Date: Sun, 08 Jun 2025 03:07:05 +0000
Message-ID: <414527.rc2134363354@nixpkgs.nixlore.dev>
In-Reply-To: <414527.patch.d5c08a2e53ff@nixpkgs.nixlore.dev>
References: <414527@nixpkgs.nixlore.dev> <414527.patch.d5c08a2e53ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414527#discussion_r2134363354
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cddlparser/default.nix b/pkgs/development/python-modules/cddlparser/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-EcGxDRGFri0nS1GpoPXnijE7xBg2RuBle7U8Byiw2ns=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +  ];

```suggestion
  build-system = [
    setuptools
  ];
```
