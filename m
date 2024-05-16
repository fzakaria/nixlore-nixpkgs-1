From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-wide: Replace unsupported dontCheck with doCheck attribute
Date: Thu, 16 May 2024 20:34:20 +0000
Message-ID: <307838.rc1603997550@nixpkgs.nixlore.dev>
In-Reply-To: <307838.patch.a3deb72d8cc9@nixpkgs.nixlore.dev>
References: <307838@nixpkgs.nixlore.dev> <307838.patch.a3deb72d8cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307838#discussion_r1603997550
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaitaistruct/default.nix b/pkgs/development/python-modules/kaitaistruct/default.nix
> @@ -29,13 +30,14 @@ buildPythonPackage rec {
>      sed '32ipackages = kaitai/compress' -i setup.cfg
>    '';
>  
> -  propagatedBuildInputs = [
> +   build-system = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
