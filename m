From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.21.1
Date: Sun, 28 Jul 2024 20:46:11 +0000
Message-ID: <324293.rc1694322119@nixpkgs.nixlore.dev>
In-Reply-To: <324293.patch.68888a7be317@nixpkgs.nixlore.dev>
References: <324293@nixpkgs.nixlore.dev> <324293.patch.68888a7be317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324293#discussion_r1694322119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyppmd/default.nix b/pkgs/development/python-modules/pyppmd/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/miurahr/pyppmd";
> +    description = "PPMd compression/decompression library";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ ByteSudoer ];
> +  };
> +

```suggestion
```
