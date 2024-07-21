From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fit-trackee: 0.7.31 -> 0.8.5
Date: Sun, 21 Jul 2024 16:21:47 +0000
Message-ID: <328942.rc1685772463@nixpkgs.nixlore.dev>
In-Reply-To: <328942.patch.8daf94c1f514@nixpkgs.nixlore.dev>
References: <328942@nixpkgs.nixlore.dev> <328942.patch.8daf94c1f514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328942#discussion_r1685772463
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/fit-trackee/default.nix b/pkgs/servers/geospatial/fit-trackee/default.nix
> @@ -25,29 +25,27 @@ let
> [...]
> -      --replace-fail 'flask = "^3.0.2"' 'flask = "*"' \
> -      --replace-fail 'pyopenssl = "^24.0.0"' 'pyopenssl = "*"' \
> -      --replace-fail 'sqlalchemy = "=1.4.51"' 'sqlalchemy = "*"'
> +      --replace-fail 'gunicorn = "^22.0.0"' 'gunicorn = "*"' \
> +      --replace-fail psycopg2-binary psycopg2
>    '';
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
