From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: add macos support
Date: Wed, 26 Jun 2024 11:11:10 +0000
Message-ID: <283874.rc1654619793@nixpkgs.nixlore.dev>
In-Reply-To: <283874@nixpkgs.nixlore.dev>
References: <283874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283874#discussion_r1654619793
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -259,7 +297,7 @@ stdenv.mkDerivation rec {
>      mainProgram = "mullvad-browser";
>      homepage = "https://mullvad.net/en/browser";
>      platforms = attrNames sources;
> -    maintainers = with maintainers; [ felschr panicgh ];
> +    maintainers = with maintainers; [ felschr panicgh heywoodlh ];

```suggestion
    maintainers = with maintainers; [ felschr heywoodlh panicgh ];
```
Nit: alphabetical order.
