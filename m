From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.captum: init at 0.7.0
Date: Sun, 17 Nov 2024 12:37:03 +0000
Message-ID: <356087.rc1845444764@nixpkgs.nixlore.dev>
In-Reply-To: <356087.patch.a2c826f6d062@nixpkgs.nixlore.dev>
References: <356087@nixpkgs.nixlore.dev> <356087.patch.a2c826f6d062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356087#discussion_r1845444764
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/captum/default.nix b/pkgs/development/python-modules/captum/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "captum";
> +  version = "0.7.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +

```suggestion
```

This is not really useful, especially if it is a version way older than the ones we officially support.
