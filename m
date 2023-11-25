From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.6.1 -> 2.7.0
Date: Sat, 25 Nov 2023 17:44:47 +0000
Message-ID: <269758.rc1405184680@nixpkgs.nixlore.dev>
In-Reply-To: <269758.patch.33b855390864@nixpkgs.nixlore.dev>
References: <269758@nixpkgs.nixlore.dev> <269758.patch.33b855390864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269758#discussion_r1405184680
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbgcode/package.nix b/pkgs/by-name/li/libbgcode/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    boost
> +    catch2
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/prusa3d/libbgcode";
> +    description = "Prusa Block & Binary G-code reader / writer / converter";
> +    license = licenses.agpl3;

```suggestion
    license = licenses.agpl3Plus;
```
According to https://github.com/prusa3d/libbgcode/blob/bc390aab4427589a6402b4c7f65cf4d0a8f987ec/pyproject.toml#L12
