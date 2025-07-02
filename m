From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sideband: init at 1.6.1
Date: Wed, 02 Jul 2025 06:31:38 +0000
Message-ID: <421656.rc2179230522@nixpkgs.nixlore.dev>
In-Reply-To: <421656.patch.d9adaa3f712f@nixpkgs.nixlore.dev>
References: <421656@nixpkgs.nixlore.dev> <421656.patch.d9adaa3f712f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421656#discussion_r2179230522
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    xsel
> +  ];
> +
> +  meta = with lib; {
> +    description = "Extensible Reticulum LXMF messaging and LXST telephony client";
> +    homepage = "https://github.com/markqvist/Sideband";
> +    license = licenses.cc-by-nc-sa-40;
> +  };

```suggestion
  meta = {
    description = "Extensible Reticulum LXMF messaging and LXST telephony client";
    homepage = "https://github.com/markqvist/Sideband";
    license = lib.licenses.cc-by-nc-sa-40;
    mainProgram = "sideband";
  };
```
https://github.com/markqvist/Sideband/blob/2d7b5d2527884a0bdcc0acc436072017fad333dc/setup.py#L113
