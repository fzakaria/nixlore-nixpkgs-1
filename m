From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Mon, 23 Dec 2024 03:31:55 +0000
Message-ID: <365111.rc1895201837@nixpkgs.nixlore.dev>
In-Reply-To: <365111.patch.01b682fe8d7c@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.patch.01b682fe8d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1895201837
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pyppmd
> +    pyzstd
> +    texttable
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/miurahr/py7zr";
> +    description = "7zip in python3 with ZStandard, PPMd, LZMA2, LZMA1, Delta, BCJ, BZip2";

```suggestion
    description = "7zip in Python 3 with ZStandard, PPMd, LZMA2, LZMA1, Delta, BCJ, BZip2";
```
