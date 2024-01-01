From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galleta: init at 20040505_1
Date: Mon, 01 Jan 2024 20:16:11 +0000
Message-ID: <278094.rc1439079797@nixpkgs.nixlore.dev>
In-Reply-To: <278094.patch.7efe9fdbcac3@nixpkgs.nixlore.dev>
References: <278094@nixpkgs.nixlore.dev> <278094.patch.7efe9fdbcac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278094#discussion_r1439079797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galleta/package.nix b/pkgs/by-name/ga/galleta/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "galleta";
> +  version = "20040505_1";
> +
> +  src = fetchzip {
> +      url = "http://sourceforge.net/projects/fast/files/Galleta/Galleta%20v${finalAttrs.version}/galleta_${finalAttrs.version}.zip";
> +      hash = "sha256-tc5XLToyQZutb51ZoBlGWXDpsSqdJ89bjzJwY8kRncA=";

```suggestion
    url = "mirror://sourceforge/projects/fast/files/Galleta/Galleta%20v${finalAttrs.version}/galleta_${finalAttrs.version}.zip";
    hash = "sha256-tc5XLToyQZutb51ZoBlGWXDpsSqdJ89bjzJwY8kRncA=";
```
