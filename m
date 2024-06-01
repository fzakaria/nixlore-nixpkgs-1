From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Sat, 01 Jun 2024 20:42:28 +0000
Message-ID: <316496.rc1623279396@nixpkgs.nixlore.dev>
In-Reply-To: <316496@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#discussion_r1623279396
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson_201601w/default.nix b/pkgs/misc/drivers/epson_201601w/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    src = fetchurl {
> +      # NOTE: Don't forget to update the webarchive link too!
> +      urls = [
> +        "https://download3.ebz.epson.net/dsc/f/03/00/15/66/51/1046e0a9f8d8ec892806a8d4921335cf6f5fd1ea/epson-inkjet-printer-201601w-${version}-1.src.rpm"
> +        "https://web.archive.org/web/20240601191136/https://download3.ebz.epson.net/dsc/f/03/00/15/66/51/1046e0a9f8d8ec892806a8d4921335cf6f5fd1ea/epson-inkjet-printer-201601w-${version}-1.src.rpm"
> +      ];
> +      sha256 = "048d72dd4dc4bd5aaa15f43b6274318ae21bcba189e41d13082da3407d54a2cd";

`hash` is preferred over `sha256`. The same value should still work.
