From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check50: init at 3.3.11
Date: Thu, 29 May 2025 17:56:00 +0000
Message-ID: <410911.rc2114471022@nixpkgs.nixlore.dev>
In-Reply-To: <410911.patch.f72358440979@nixpkgs.nixlore.dev>
References: <410911@nixpkgs.nixlore.dev> <410911.patch.f72358440979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410911#discussion_r2114471022
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lib50/default.nix b/pkgs/development/python-modules/lib50/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "termcolor"
> +    "jellyfish"
> +  ];
> +
> +  pythonImportsCheck = [ "lib50" ];
> +
> +  # latest GitHub release is several years old and doesn't include
> +  # tests and neither does pypi version include tests

```suggestion
  # tests and neither does pypi version include tests
  doCheck = false;
```
