From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: init at 0.6.6
Date: Wed, 12 Mar 2025 23:07:11 +0000
Message-ID: <388519.rc1992412549@nixpkgs.nixlore.dev>
In-Reply-To: <388519.patch.8c5e9cdbf0eb@nixpkgs.nixlore.dev>
References: <388519@nixpkgs.nixlore.dev> <388519.patch.8c5e9cdbf0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388519#discussion_r1992412549
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uv-build/built-by-uv.nix b/pkgs/development/python-modules/uv-build/built-by-uv.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = "${uv.src}/scripts/packages/built-by-uv";
> +
> +  build-system = [ uv-build ];
> +
> +  dependencies = [ anyio ];
> +
> +  pythonImportsCheck = [ pname ];

```suggestion
  pythonImportsCheck = [ "built_by_uv" ];
```
