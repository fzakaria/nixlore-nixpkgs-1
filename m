From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check50: init at 3.3.11
Date: Thu, 29 May 2025 17:56:21 +0000
Message-ID: <410911.rc2114471583@nixpkgs.nixlore.dev>
In-Reply-To: <410911.patch.201195910615@nixpkgs.nixlore.dev>
References: <410911@nixpkgs.nixlore.dev> <410911.patch.201195910615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410911#discussion_r2114471583
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/check50/package.nix b/pkgs/by-name/ch/check50/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    requests
> +    setuptools # required for import pkg_resources
> +    termcolor
> +  ];
> +
> +  pythonImportsCheck = [ "check50" ];
> +
> +  nativeCheckInputs = [ versionCheckHook ];

```suggestion
  # No python tests
  nativeCheckInputs = [ versionCheckHook ];
```
