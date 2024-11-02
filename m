From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devtoolbox: init at 1.2 (and dependencies)
Date: Sat, 02 Nov 2024 11:48:06 +0000
Message-ID: <353033.rc1826554321@nixpkgs.nixlore.dev>
In-Reply-To: <353033.patch.d5eb164726f1@nixpkgs.nixlore.dev>
References: <353033@nixpkgs.nixlore.dev> <353033.patch.d5eb164726f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353033#discussion_r1826554321
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uuid6/default.nix b/pkgs/development/python-modules/uuid6/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pythonOlder,
> +  setuptools,
> +  python3Packages,
> +}:
> +buildPythonPackage rec {
> +  pname = "uuid6";
> +  version = "2024.7.10";
> +  disabled = pythonOlder "3.8";

```suggestion
```
