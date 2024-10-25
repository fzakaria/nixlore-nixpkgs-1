From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.xhtml2pdf: fix build
Date: Fri, 25 Oct 2024 20:04:22 +0000
Message-ID: <351113.rc1817279656@nixpkgs.nixlore.dev>
In-Reply-To: <351113.patch.d4acecdbf675@nixpkgs.nixlore.dev>
References: <351113@nixpkgs.nixlore.dev> <351113.patch.d4acecdbf675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351113#discussion_r1817279656
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xhtml2pdf/default.nix b/pkgs/development/python-modules/xhtml2pdf/default.nix
> @@ -31,21 +30,10 @@ buildPythonPackage rec {
> [...]
> -    (fetchpatch2 {
> -      name = "reportlab-compat.patch";
> -      url = "https://github.com/xhtml2pdf/xhtml2pdf/commit/1252510bd23b833b45b4d252aeac62c1eb51eeef.patch";
> -      hash = "sha256-9Fkn086uh2biabmiChbBna8Q4lJV/604yX1ng9j5TGs=";
> -    })
> -  ];
> -
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
