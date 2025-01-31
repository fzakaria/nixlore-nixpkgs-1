From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tivars: init at 0.9.2
Date: Fri, 31 Jan 2025 14:08:25 +0000
Message-ID: <371840.rc1937376687@nixpkgs.nixlore.dev>
In-Reply-To: <371840.rc1936825411@nixpkgs.nixlore.dev>
References: <371840@nixpkgs.nixlore.dev> <371840.rc1936825411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371840#discussion_r1937376687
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

Ok nevermind.

Explicitly add
```nix
# No tests
doCheck = false;
```
then.
