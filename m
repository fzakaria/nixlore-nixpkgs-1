From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankama-launcher: init at 3.12.24
Date: Sat, 30 Nov 2024 09:58:28 +0000
Message-ID: <337438.rc1864194128@nixpkgs.nixlore.dev>
In-Reply-To: <337438.patch.1f3aeb467dbe@nixpkgs.nixlore.dev>
References: <337438@nixpkgs.nixlore.dev> <337438.patch.1f3aeb467dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337438#discussion_r1864194128
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ankama-launcher/package.nix b/pkgs/by-name/an/ankama-launcher/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +let
> +  pname = "ankama-launcher";
> +  version = "3.12.17";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://launcher.cdn.ankama.com/installers/production/Dofus-Setup-x86_64.AppImage";
> +    hash = "sha256-ssCjFrQYI/pxnsjcy1xLSpuGGy0NGMOcNP9RiNDhE/w=";

```suggestion
    hash = "sha256-SfK8zfWcxpILi6VGK72ja0WgIDIvZ4nOR70ToEt9rMk=";
```
