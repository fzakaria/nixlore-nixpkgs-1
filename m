From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] WIP: python311Packages.nerfstudio: init at 1.1.2
Date: Thu, 31 Oct 2024 09:20:21 +0000
Message-ID: <320599.rc1824131211@nixpkgs.nixlore.dev>
In-Reply-To: <320599.patch.6909fb9a9443@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev> <320599.patch.6909fb9a9443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599#discussion_r1824131211
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gsplat/default.nix b/pkgs/development/python-modules/gsplat/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "gsplat" ];
> +
> +  meta = with lib; {
> +    description = "CUDA accelerated rasterization of gaussian splatting";
> +    homepage = "https://github.com/nerfstudio-project/gsplat";
> +    license = licenses.asl20;

```suggestion
    homepage = "https://github.com/nerfstudio-project/gsplat";
    changelog = "https://github.com/nerfstudio-project/gsplat/releases/tag/v${version}";
    license = licenses.asl20;
```
