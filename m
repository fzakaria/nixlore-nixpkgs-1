From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Wed, 31 Jul 2024 16:52:54 +0000
Message-ID: <325541.rc1698825310@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.c30fa9a76ce2@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.c30fa9a76ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1698825310
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/siphashc/default.nix b/pkgs/development/python-modules/siphashc/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pname = "siphashc";
> +    inherit version;
> +    sha256 = "sha256-ptNpy7VkUXHbjvdir6v+eYOmtQ/j8XPXq4lj7ceS/5s=";
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ pname ];

```suggestion
  pythonImportsCheck = [ "siphashc" ];
```
