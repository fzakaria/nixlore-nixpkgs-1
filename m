From: "FilipeS0usa" <FilipeS0usa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankama-launcher: init at 3.12.24
Date: Wed, 18 Sep 2024 22:07:03 +0000
Message-ID: <337438.rc1765787577@nixpkgs.nixlore.dev>
In-Reply-To: <337438.patch.1f3aeb467dbe@nixpkgs.nixlore.dev>
References: <337438@nixpkgs.nixlore.dev> <337438.patch.1f3aeb467dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337438#discussion_r1765787577
X-GitHub-Login: FilipeS0usa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +let
> +  pname = "ankama-launcher";
> +  version = "3.12.17";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://launcher.cdn.ankama.com/installers/production/Ankama%20Launcher-Setup-x86_64.AppImage";
> +    hash = "sha256-aD5YYcye/WPpb0Kir55qCL+RGbK8ZSdmi4NKmqKkW/Y=";

The corresponding hash should be the following:
```suggestion
    hash = "sha256-ssCjFrQYI/pxnsjcy1xLSpuGGy0NGMOcNP9RiNDhE/w=";
```
