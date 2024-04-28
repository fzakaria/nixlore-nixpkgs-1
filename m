From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srgn: init at 0.10.2
Date: Sun, 28 Apr 2024 21:31:03 +0000
Message-ID: <293076.rc1582397811@nixpkgs.nixlore.dev>
In-Reply-To: <293076.patch.4c8c30b01663@nixpkgs.nixlore.dev>
References: <293076@nixpkgs.nixlore.dev> <293076.patch.4c8c30b01663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293076#discussion_r1582397811
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srgn/package.nix b/pkgs/by-name/sr/srgn/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "9df9fe772df140c2cd0f3c8311c1e12c210838de";
> +    hash = "sha256-qUkuE0Tws7pl0Hd9Dsi6+V74ErCv+BwdvTdCbvAjgIc=";
> +  };
> +
> +  cargoHash = "sha256-B0epxhyPoImoclQRQHVgKPxnEdb8ER2mjJgse7FtgqU=";
> +
> +  meta = with lib; {
> +    description = "A code surgeon for precise text and code transplantation.";

```suggestion
    description = "A code surgeon for precise text and code transplantation";
```
