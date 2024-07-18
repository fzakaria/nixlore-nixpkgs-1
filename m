From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Thu, 18 Jul 2024 07:44:41 +0000
Message-ID: <320189.rc1682366119@nixpkgs.nixlore.dev>
In-Reply-To: <320189.patch.0c9bad7f0971@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.patch.0c9bad7f0971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1682366119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "DMT.core" ];
> +
> +  LD_LIBRARY_PATH = "${stdenv.cc.cc.lib}/lib/";
> +
> +  checkPhase = ''

```suggestion
  preCheck = ''
```
