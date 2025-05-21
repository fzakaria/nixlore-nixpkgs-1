From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paraview, qgis: require big-parallel system feature
Date: Wed, 21 May 2025 06:28:07 +0000
Message-ID: <409257.rc2099460570@nixpkgs.nixlore.dev>
In-Reply-To: <409257.patch.a387fb2b71c2@nixpkgs.nixlore.dev>
References: <409257@nixpkgs.nixlore.dev> <409257.patch.a387fb2b71c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409257#discussion_r2099460570
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
> @@ -197,6 +197,9 @@ mkDerivation rec {
>      done
>    '';
>  
> +  # >9k obbjects, >3h build time on a normal build slot

```suggestion
  # >9k objects, >3h build time on a normal build slot
```
