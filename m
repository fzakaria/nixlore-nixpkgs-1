From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goffice: 0.10.56 -> 0.10.57
Date: Tue, 13 Feb 2024 19:56:07 +0000
Message-ID: <288583.rc1488504353@nixpkgs.nixlore.dev>
In-Reply-To: <288583.patch.28573bfa6804@nixpkgs.nixlore.dev>
References: <288583@nixpkgs.nixlore.dev> <288583.patch.28573bfa6804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288583#discussion_r1488504353
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/goffice/default.nix b/pkgs/development/libraries/goffice/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "0.10.57";
>  
>    outputs = [ "out" "dev" "devdoc" ];
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "uGQKL+4MCld4SypbkpRKKTLHidsQOd31ommtY0eW5+I=";
> +    sha256 = "Zr/X4x0vZ1bVpiw2cDg8u6ArPLTBBClQGSqAG3Kjyas=";

```suggestion
    hash = "Zr/X4x0vZ1bVpiw2cDg8u6ArPLTBBClQGSqAG3Kjyas=";
```
