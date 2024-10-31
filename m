From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{pycvc,pypicohsm}: init
Date: Thu, 31 Oct 2024 14:09:26 +0000
Message-ID: <340589.rc1824544032@nixpkgs.nixlore.dev>
In-Reply-To: <340589.patch.baef9b3e7606@nixpkgs.nixlore.dev>
References: <340589@nixpkgs.nixlore.dev> <340589.patch.baef9b3e7606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340589#discussion_r1824544032
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycvc/default.nix b/pkgs/development/python-modules/pycvc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  python3,
> +  python3Packages,
> +  fetchPypi,
> +}:
> +python3Packages.buildPythonPackage rec {
> +  pname = "pycvc";
> +  version = "1.5.0";
> +

```suggestion
  format = "setuptools";

```
