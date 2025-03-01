From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.platformio: init at 6.1.17
Date: Sat, 01 Mar 2025 09:13:46 +0000
Message-ID: <384437.rc1976371094@nixpkgs.nixlore.dev>
In-Reply-To: <384437.patch.b7594a496d40@nixpkgs.nixlore.dev>
References: <384437@nixpkgs.nixlore.dev> <384437.patch.b7594a496d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384437#discussion_r1976371094
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/platformio-core/default.nix b/pkgs/development/python-modules/platformio-core/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  semantic-version,
> +  tabulate,
> +  urllib3,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "platformio";
> +  version = "6.1.17";

```suggestion
  version = "6.1.17";
  pyproject = true;
```

Please, move `pyproject = true;` here. (nit)
