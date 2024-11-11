From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Mon, 11 Nov 2024 07:34:30 +0000
Message-ID: <310975.rc1836072048@nixpkgs.nixlore.dev>
In-Reply-To: <310975.patch.89fe8b17966e@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev> <310975.patch.89fe8b17966e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975#discussion_r1836072048
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymonocypher/default.nix b/pkgs/development/python-modules/pymonocypher/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  build-system = [
> +    cython
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [ numpy ];
> +

```suggestion

  doCheck = true;
  nativeCheckInputs = [ pytestCheckHook ];
```
