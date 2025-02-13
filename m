From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pykickstart: init at 3.62
Date: Thu, 13 Feb 2025 08:43:26 +0000
Message-ID: <381653.rc1954061603@nixpkgs.nixlore.dev>
In-Reply-To: <381653.patch.893c19197383@nixpkgs.nixlore.dev>
References: <381653@nixpkgs.nixlore.dev> <381653.patch.893c19197383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381653#discussion_r1954061603
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pykickstart/package.nix b/pkgs/by-name/py/pykickstart/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [
> +    gettext
> +    git
> +  ];
> +
> +  meta = {
> +    description = "Pykickstart is a Python 2 and Python 3 library consisting of a data representation of kickstart files, a parser to read files into that representation, and a writer to generate kickstart files.";
> +    homepage = "https://github.com/pykickstart/pykickstart";

```suggestion
    homepage = "https://github.com/pykickstart/pykickstart";
    changelog = "https://github.com/pykickstart/pykickstart/releases/tag/r${version}";
```
