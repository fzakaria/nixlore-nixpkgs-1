From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyipopt: init at 1.5.0
Date: Fri, 01 Nov 2024 22:25:45 +0000
Message-ID: <349036.rc1826345293@nixpkgs.nixlore.dev>
In-Reply-To: <349036.patch.201b0b054e8d@nixpkgs.nixlore.dev>
References: <349036@nixpkgs.nixlore.dev> <349036.patch.201b0b054e8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349036#discussion_r1826345293
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  buildInputs = [ ipopt ];
> +
> +  build-system = [
> +    cython
> +    numpy

```suggestion
```
