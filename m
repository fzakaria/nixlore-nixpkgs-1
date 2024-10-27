From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mim-solvers: init at 0.0.5
Date: Sun, 27 Oct 2024 16:08:14 +0000
Message-ID: <345494.rc1818132084@nixpkgs.nixlore.dev>
In-Reply-To: <345494.patch.f2800a6eb3b8@nixpkgs.nixlore.dev>
References: <345494@nixpkgs.nixlore.dev> <345494.patch.f2800a6eb3b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345494#discussion_r1818132084
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    (lib.cmakeBool "BUILD_WITH_PROXSUITE" true)
> +  ];
> +
> +  doCheck = true;
> +  pythonImportsCheck = [ "mim_solvers" ];
> +
> +  meta = {
> +    description = "Implementation of numerical solvers used in the Machines in Motion Laboratory";

```suggestion
    description = "Numerical solvers used in the Machines in Motion Laboratory";
```
