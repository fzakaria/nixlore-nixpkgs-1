From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-isearch: unstable-2022-03-24 -> 2.20220925.4.0a-unstable-2025-03-16
Date: Wed, 16 Apr 2025 08:43:15 +0000
Message-ID: <393952.rc2046416321@nixpkgs.nixlore.dev>
In-Reply-To: <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
References: <393952@nixpkgs.nixlore.dev> <393952.patch.1f66861968c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393952#discussion_r2046416321
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
> @@ -47,14 +50,23 @@ stdenv.mkDerivation {
> [...]
> +
> +    runHook postInstall
>    '';
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Novel multimodal search and retrieval engine";
>      homepage = "https://github.com/re-Isearch/";

```suggestion
    homepage = "https://nlnet.nl/project/Re-iSearch/";
```
Seems more useful than the very bare-bones github org
