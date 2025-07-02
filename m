From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sideband: init at 1.6.1
Date: Wed, 02 Jul 2025 06:37:33 +0000
Message-ID: <421656.rc2179239520@nixpkgs.nixlore.dev>
In-Reply-To: <421656.patch.a0eee1a578ef@nixpkgs.nixlore.dev>
References: <421656@nixpkgs.nixlore.dev> <421656.patch.a0eee1a578ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421656#discussion_r2179239520
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycodec2/default.nix b/pkgs/development/python-modules/pycodec2/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    numpy_1
> +  ];
> +
> +  meta = with lib; {
> +    description = "Cython wrapper for Codec 2";
> +    homepage = "https://github.com/gregorias/pycodec2";
> +    license = licenses.bsd3;
> +  };

```suggestion
  meta = {
    description = "Cython wrapper for Codec 2";
    homepage = "https://github.com/gregorias/pycodec2";
    license = lib.licenses.bsd3;
  };
```
