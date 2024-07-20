From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.brother-ql: switch to maintained fork
Date: Sat, 20 Jul 2024 05:47:17 +0000
Message-ID: <328273.rc1685265917@nixpkgs.nixlore.dev>
In-Reply-To: <328273.patch.5bc1418a2b31@nixpkgs.nixlore.dev>
References: <328273@nixpkgs.nixlore.dev> <328273.patch.5bc1418a2b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328273#discussion_r1685265917
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
> @@ -48,7 +42,7 @@ buildPythonPackage rec {
>        Python package for the raster language protocol of the Brother QL series label printers
>        (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800, QL-820NWB, QL-1050 and more)
>      '';
> -    homepage = "https://github.com/pklaus/brother_ql";
> +    homepage = "https://github.com/LunarEclipse363/brother_ql_next";
>      license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```
