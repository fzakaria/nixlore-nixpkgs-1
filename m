From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoarder: rename to karakeep, nixos/karakeep: init module
Date: Sun, 20 Apr 2025 15:15:36 +0000
Message-ID: <399603.rc2051745940@nixpkgs.nixlore.dev>
In-Reply-To: <399603.patch.0b36722ae125@nixpkgs.nixlore.dev>
References: <399603@nixpkgs.nixlore.dev> <399603.patch.0b36722ae125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399603#discussion_r2051745940
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
> @@ -81,56 +81,56 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Remove broken symlinks
>      find $out -type l ! -exec test -e {} \; -delete
>    '';
>  
>    meta = {
> -    homepage = "https://github.com/hoarder-app/hoarder";
> +    homepage = "https://karakeep.app/";
>      description = "Self-hostable bookmark-everything app with a touch of AI for the data hoarders out there";

Maybe update the description from the Karakeep GitHub?

```suggestion
    description = "Self-hostable bookmark-everything app (links, notes and images) with AI-based automatic tagging and full text search";
```
