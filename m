From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phonemizer: fix build
Date: Sun, 10 Nov 2024 10:22:34 +0000
Message-ID: <354946.rc1835649376@nixpkgs.nixlore.dev>
In-Reply-To: <354946.patch.fc94ad90fb0e@nixpkgs.nixlore.dev>
References: <354946@nixpkgs.nixlore.dev> <354946.patch.fc94ad90fb0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354946#discussion_r1835649376
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
> @@ -10,22 +10,20 @@
> [...]
> +  pytest,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "phonemizer";
>    version = "3.3.0";
> -  format = "setuptools";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
