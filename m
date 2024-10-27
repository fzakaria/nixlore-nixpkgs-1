From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scienceplots: init at 2.1.1
Date: Sun, 27 Oct 2024 08:53:07 +0000
Message-ID: <318346.rc1818014756@nixpkgs.nixlore.dev>
In-Reply-To: <318346.patch.37ffc6ef5dd5@nixpkgs.nixlore.dev>
References: <318346@nixpkgs.nixlore.dev> <318346.patch.37ffc6ef5dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318346#discussion_r1818014756
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scienceplots/default.nix b/pkgs/development/python-modules/scienceplots/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-2NGX40EPh+va0LnCZeqrWWCU+wgtlxI+g19rwygAq1Q=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ matplotlib ];
> +

```suggestion

  pythonImportsCheck = [ "scienceplots" ];

```
This will ensure the package can be imported.
