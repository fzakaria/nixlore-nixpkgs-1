From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Thu, 27 Feb 2025 13:12:09 +0000
Message-ID: <367552.rc1973556799@nixpkgs.nixlore.dev>
In-Reply-To: <367552.patch.110d7b29b302@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev> <367552.patch.110d7b29b302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#discussion_r1973556799
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
> @@ -19,19 +19,19 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.${finalAttrs.version}.tar.gz";
> -    hash = "sha256-uXbiuA1XPWZVwQGLh47rKzCZSEUEPWqYALqMuCGA7do=";
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";
> +    tag = version;
> +    hash = "sha256-HUa7WSMWNzjGZ0PMOnIIvwg6ulFETlKCQtv5nDhLhog=";

```suggestion
    hash = "sha256-2+6uDRyVvo0HB27Vw0ub2qap1zJalxuMtvLsFetEOEw=";
```
