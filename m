From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: refactor to use ophcrack
Date: Mon, 29 Jul 2024 06:46:46 +0000
Message-ID: <327030.rc1694669879@nixpkgs.nixlore.dev>
In-Reply-To: <327030.patch.c30be260a965@nixpkgs.nixlore.dev>
References: <327030@nixpkgs.nixlore.dev> <327030.patch.c30be260a965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327030#discussion_r1694669879
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +
> +  pname = "ophcrack";
> +  version = "3.8.0";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/ophcrack/files/ophcrack/${version}/ophcrack-${version}.tar.bz2";

```suggestion
    url = "mirror://ophcrack/ophcrack/${version}/ophcrack-${version}.tar.bz2";
```
