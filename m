From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpwatch: init at 3.6
Date: Fri, 19 Apr 2024 07:26:08 +0000
Message-ID: <293208.rc1571947804@nixpkgs.nixlore.dev>
In-Reply-To: <293208.patch.56386d2dfce5@nixpkgs.nixlore.dev>
References: <293208@nixpkgs.nixlore.dev> <293208.patch.56386d2dfce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293208#discussion_r1571947804
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arpwatch/package.nix b/pkgs/by-name/ar/arpwatch/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "arpwatch";
> +  version = "3.6";
> +
> +  src = fetchurl {
> +    url = "https://ee.lbl.gov/downloads/${pname}/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-+GUp/lf9taL/VBO8E8JFBj+Zs790JCH9MTMnIXW+gVY=";

```suggestion
    hash = "sha256-+GUp/lf9taL/VBO8E8JFBj+Zs790JCH9MTMnIXW+gVY=";
```
