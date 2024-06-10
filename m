From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: init at 2.0.5
Date: Mon, 10 Jun 2024 09:56:31 +0000
Message-ID: <317309.rc1632981823@nixpkgs.nixlore.dev>
In-Reply-To: <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
References: <317309@nixpkgs.nixlore.dev> <317309.patch.7d429676efe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317309#discussion_r1632981823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytmdesktop/package.nix b/pkgs/by-name/yt/ytmdesktop/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  fetchurl,
> +  makeDesktopItem,
> +  makeWrapper,
> +  nix-update-script,
> +  stdenvNoCC,
> +  zstd,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {

```suggestion
  stdenv,
  zstd,
}:
stdenv.mkDerivation (finalAttrs: {
```
