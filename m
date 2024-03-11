From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daff: init at 1.3.46
Date: Mon, 11 Mar 2024 10:59:28 +0000
Message-ID: <291597.rc1519532829@nixpkgs.nixlore.dev>
In-Reply-To: <291597.patch.bc06b7de0a1c@nixpkgs.nixlore.dev>
References: <291597@nixpkgs.nixlore.dev> <291597.patch.bc06b7de0a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291597#discussion_r1519532829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daff/default.nix b/pkgs/development/python-modules/daff/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "daff";
> +  version = "1.3.46";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ItDan9ajJ1tUySapyXsYD5JYqtZRE+oY8/7FLLrc2Bg=";
> +  };

```suggestion
  };

  # there are no tests
  doCheck = false;
```
