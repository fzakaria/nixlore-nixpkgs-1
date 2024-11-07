From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Thu, 07 Nov 2024 08:21:26 +0000
Message-ID: <323382.rc1832240293@nixpkgs.nixlore.dev>
In-Reply-To: <323382.rc1830977424@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.rc1830977424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1832240293
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix b/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mozjpeg_lossless_optimization";
> +  version = "1.1.3";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "mozjpeg-lossless-optimization";
> +    sha256 = "sha256-cl2Ydy6UP8oYsIAcuU5kXEd/9S5WrQsnvdt23fCRyj4=";

Amended.
