From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.h5netcdf: 1.4.1 -> 1.5.0
Date: Wed, 12 Feb 2025 03:38:22 +0000
Message-ID: <379900.rc1951930743@nixpkgs.nixlore.dev>
In-Reply-To: <379900.patch.0aed334603b6@nixpkgs.nixlore.dev>
References: <379900@nixpkgs.nixlore.dev> <379900.patch.0aed334603b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379900#discussion_r1951930743
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5netcdf/default.nix b/pkgs/development/python-modules/h5netcdf/default.nix
> @@ -12,14 +12,14 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-fIQBq4B/83yXmO3JDZlGdZWJLmxUGl1avrj1OqtTNf4=";
> +    hash = "sha256-nWwoFHZ3vQdXh4garbJNL9sLwDGUgby10qVNxLlMS6k=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
and use `dependencies`
