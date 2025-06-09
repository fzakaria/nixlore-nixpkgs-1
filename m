From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-moegirl: init at 20250609
Date: Mon, 09 Jun 2025 06:33:07 +0000
Message-ID: <354930.rc2135118433@nixpkgs.nixlore.dev>
In-Reply-To: <354930.patch.371aac4241b7@nixpkgs.nixlore.dev>
References: <354930@nixpkgs.nixlore.dev> <354930.patch.371aac4241b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354930#discussion_r2135118433
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-moegirl/package.nix b/pkgs/by-name/ri/rime-moegirl/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  stdenvNoCC,
> +  lib,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "rime-moegirl";
> +  version = "20241109";
> +  src = fetchurl {
> +    url = "https://github.com/outloudvi/mw2fcitx/releases/download/20241109/moegirl.dict.yaml";

```suggestion
    url = "https://github.com/outloudvi/mw2fcitx/releases/download/${finalAttrs.version}/moegirl.dict.yaml";
```
