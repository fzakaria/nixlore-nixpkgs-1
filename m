From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Wed, 28 May 2025 20:15:21 +0000
Message-ID: <411842.rc2112672093@nixpkgs.nixlore.dev>
In-Reply-To: <411842.rc2112654801@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.rc2112654801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2112672093
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  lib.fix (self: {
> +    pname = "epson_201310w";
> +    version = "1.0.1";
> +
> +    src = fetchurl {
> +      urls = [
> +        "https://download3.ebz.epson.net/dsc/f/03/00/15/64/77/6f825c323a9f4b8429e3f9f0f4e9c50b1b15f583/epson-inkjet-printer-201310w-${self.version}-1.src.rpm"
> +        "https://web.archive.org/web/https://download3.ebz.epson.net/dsc/f/03/00/15/64/77/6f825c323a9f4b8429e3f9f0f4e9c50b1b15f583/epson-inkjet-printer-201310w-${self.version}-1.src.rpm"

i thought it would be some kind of fail-safe for people who may have troubles accessing epson download center, i just copied that practice from [epson_201207w](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ep/epson_201207w/package.nix)
