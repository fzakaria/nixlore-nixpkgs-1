From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataclass-csv: init at 1.4.0
Date: Wed, 04 Jun 2025 03:15:36 +0000
Message-ID: <413655.rc2125448921@nixpkgs.nixlore.dev>
In-Reply-To: <413655.patch.87499d4fba47@nixpkgs.nixlore.dev>
References: <413655@nixpkgs.nixlore.dev> <413655.patch.87499d4fba47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413655#discussion_r2125448921
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataclass-csv/default.nix b/pkgs/development/python-modules/dataclass-csv/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  dependencies = [
> +    distutils
> +  ];
> +
> +  pythonImportsCheck = [ "dataclass_csv" ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
```
not necessary, auto included in buildPythonPackage :)
