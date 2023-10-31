From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zpix-pixel-font: init at 3.1.8
Date: Tue, 31 Oct 2023 22:46:50 +0000
Message-ID: <264255.rc1378231270@nixpkgs.nixlore.dev>
In-Reply-To: <264255.patch.3e548066a4e7@nixpkgs.nixlore.dev>
References: <264255@nixpkgs.nixlore.dev> <264255.patch.3e548066a4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264255#discussion_r1378231270
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zp/zpix-pixel-font/package.nix b/pkgs/by-name/zp/zpix-pixel-font/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      name = "zpix-pixel-font.ttf";
> +      url = "https://github.com/SolidZORO/zpix-pixel-font/releases/download/v${version}/zpix.ttf";
> +      hash = "sha256-UIgLGsVTbyhYMKfTYiA+MZmV4dFT9HX3sxTdrcc4vE0=";
> +    })
> +  ];
> +
> +  dontUnpack = true;
> +

```suggestion
    __structuredAttrs = true;

```
