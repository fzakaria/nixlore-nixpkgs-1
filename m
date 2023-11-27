From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Mon, 27 Nov 2023 15:04:52 +0000
Message-ID: <269686.rc1406299153@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1406299153
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qcustomplot/default.nix b/pkgs/applications/graphics/qcustomplot/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, fetchurl, qt5, gcc, cmake, pkg-config }:
> +stdenv.mkDerivation {
> +  pname = "qcustomplot";
> +  version = "2.1.1";
> +  src = fetchurl {
> +    url = "https://www.qcustomplot.com/release/2.1.1/QCustomPlot-source.tar.gz";

```suggestion
    url = "https://www.qcustomplot.com/release/${version}/QCustomPlot-source.tar.gz";
```
