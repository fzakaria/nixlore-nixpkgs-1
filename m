From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelpwnr: init at untable-2023-12-30, pixelpwner-server: init at 2024-03-13
Date: Tue, 04 Jun 2024 14:29:21 +0000
Message-ID: <314867.rc1626121594@nixpkgs.nixlore.dev>
In-Reply-To: <314867.patch.6af83985dbd9@nixpkgs.nixlore.dev>
References: <314867@nixpkgs.nixlore.dev> <314867.patch.6af83985dbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314867#discussion_r1626121594
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelpwnr/package.nix b/pkgs/by-name/pi/pixelpwnr/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  cargoHash = "sha256-n2lUpzb8yQRBXuT5lF276XAHc95G0WzGny9H4IOO8Ng=";
> +
> +  meta = with lib; {
> +    homepage = "https://timvisee.com/projects/pixelpwnr";
> +    description =
> +      "Insanely fast pixelflut client for images and animations written in Rust";
> +    license = licenses.gpl3;

Instead use lib directly here. See #208242


```suggestion
    license = lib.licenses.gpl3;
```
