From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.21.1
Date: Wed, 03 Jul 2024 13:35:36 +0000
Message-ID: <324293.rc1664206586@nixpkgs.nixlore.dev>
In-Reply-To: <324293.patch.1ef3d6fd9f94@nixpkgs.nixlore.dev>
References: <324293@nixpkgs.nixlore.dev> <324293.patch.1ef3d6fd9f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324293#discussion_r1664206586
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  pythonImportsCheck = [ "inflate64" ];
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/miurahr/inflate64";
> +    description = "Compress and decompress with Enhanced Deflate compression algorithm";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ ByteSudoer ];

```suggestion
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ ByteSudoer ];
```
