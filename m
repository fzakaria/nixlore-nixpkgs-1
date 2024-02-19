From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kchat: init at 2.4.0
Date: Mon, 19 Feb 2024 18:54:26 +0000
Message-ID: <289983.rc1494932810@nixpkgs.nixlore.dev>
In-Reply-To: <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
References: <289983@nixpkgs.nixlore.dev> <289983.patch.597a204ef75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289983#discussion_r1494932810
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +appimageTools.wrapType2 rec {
> +  pname = "kchat";
> +  version = "2.4.0";
> +
> +  src = fetchurl {
> +    url = "https://download.storage5.infomaniak.com/${pname}/${pname}-desktop-${version}-linux-x86_64.AppImage";
> +    name = "${pname}-${version}.AppImage";
> +    sha256 = "sha256-8mkkHod7iBhHVAL/vQCVnmwVlPGikdHhtiEaFVIayrU=";

```suggestion
    hash = "sha256-8mkkHod7iBhHVAL/vQCVnmwVlPGikdHhtiEaFVIayrU=";
```
