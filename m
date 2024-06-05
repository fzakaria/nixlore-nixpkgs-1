From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Wed, 05 Jun 2024 11:52:04 +0000
Message-ID: <308317.rc1627607065@nixpkgs.nixlore.dev>
In-Reply-To: <308317@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1627607065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-idprt/package.nix b/pkgs/by-name/cu/cups-idprt/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "cups-idprt";
> +  version = "1.4.2";
> +
> +  src = fetchurl {
> +    name = "idprt_tspl_printer_linux_driver_v${version}.zip";
> +    url = "https://www.idprt.com/prt_v2/files/down_file/id/131/fid/431.html"; # NOTE: This is NOT an HTML page, but a ZIP file
> +    sha256 = "sha256-xY5E1RUNQwK0BO+0JMT7oHCAvSe79t7UU65IOzRQs/Q=";

```suggestion
    hash = "sha256-xY5E1RUNQwK0BO+0JMT7oHCAvSe79t7UU65IOzRQs/Q=";
```
