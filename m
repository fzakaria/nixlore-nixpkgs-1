From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.geoarrow-pandas: init at 0.1.2
Date: Thu, 17 Oct 2024 21:20:34 +0000
Message-ID: <349312.rc1805446692@nixpkgs.nixlore.dev>
In-Reply-To: <349312.patch.0f949a0bffab@nixpkgs.nixlore.dev>
References: <349312@nixpkgs.nixlore.dev> <349312.patch.0f949a0bffab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349312#discussion_r1805446692
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-c/default.nix b/pkgs/development/python-modules/geoarrow-c/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    pyarrow
> +    numpy
> +  ];
> +
> +  pythonImportsCheck = [ "geoarrow.c" ];
> +
> +  meta = with lib; {
> +    description = "Geoarrow types";

```suggestion
    description = "Experimental C and C++ implementation of the GeoArrow specification";
```
