From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image2display: init at 1.1.6.0
Date: Mon, 17 Feb 2025 13:43:01 +0000
Message-ID: <382537.rc1958264732@nixpkgs.nixlore.dev>
In-Reply-To: <382537.patch.9c5f86aa9a50@nixpkgs.nixlore.dev>
References: <382537@nixpkgs.nixlore.dev> <382537.patch.9c5f86aa9a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382537#discussion_r1958264732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/image2display/package.nix b/pkgs/by-name/im/image2display/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    rm $out/bin/libAvaloniaNative.*
> +    rm $out/bin/libHarfBuzzSharp.*
> +    rm $out/bin/libSkiaSharp.*
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/chenxuuu/image2display/blob/master/README_EN.md";
> +    description = "A cross-platform image and font data processing tool for generating data usable by microcontrollers.";

```suggestion
    description = "Cross-platform image and font data processing tool for generating data usable by microcontrollers";
```
