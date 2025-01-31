From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tivars: init at 0.9.2
Date: Fri, 31 Jan 2025 08:04:51 +0000
Message-ID: <371840.rc1936825411@nixpkgs.nixlore.dev>
In-Reply-To: <371840.patch.b87aec3187bb@nixpkgs.nixlore.dev>
References: <371840@nixpkgs.nixlore.dev> <371840.patch.b87aec3187bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371840#discussion_r1936825411
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tivars/default.nix b/pkgs/development/python-modules/tivars/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  pythonImportsCheck = [ "tivars" ];
> +

```suggestion
  pythonImportsCheck = [ "tivars" ];

  nativeCheckInputs = [
    pytestCheckHook
  ];

```
Please try to run the tests.
