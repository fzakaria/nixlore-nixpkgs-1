From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Fri, 10 Jan 2025 16:08:11 +0000
Message-ID: <371277.rc1910592112@nixpkgs.nixlore.dev>
In-Reply-To: <371277.patch.4a6bc638b034@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev> <371277.patch.4a6bc638b034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#discussion_r1910592112
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runstats/default.nix b/pkgs/development/python-modules/runstats/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pytest-xdist
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "runstats" ];
> +
> +  meta = {
> +    description = "Python module for computing statistics and regression in a single pass.";

`meta.description` should not end with a period (see [docs](https://github.com/NixOS/nixpkgs/blob/9a0f387ecc4a7958040ffa37ea6d6651bd751604/pkgs/README.md#meta-attributes))

```suggestion
    description = "Python module for computing statistics and regression in a single pass";
```
