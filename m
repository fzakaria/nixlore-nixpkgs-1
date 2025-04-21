From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: 0.9.34 -> 0.9.36
Date: Mon, 21 Apr 2025 18:33:32 +0000
Message-ID: <399667.rc2052834554@nixpkgs.nixlore.dev>
In-Reply-To: <399667.patch.cadf02efa232@nixpkgs.nixlore.dev>
References: <399667@nixpkgs.nixlore.dev> <399667.patch.cadf02efa232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399667#discussion_r2052834554
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
> @@ -31,7 +31,7 @@ buildPythonPackage rec {
>                  "${libmediainfo}/lib/libmediainfo${stdenv.hostPlatform.extensions.sharedLibrary}.0"
>    '';
>  
> -  nativeBuildInputs = [ setuptools-scm ];
> +  nativeBuildInputs = [ pdm-backend ];

```suggestion
  build-system = [ pdm-backend ];
```
