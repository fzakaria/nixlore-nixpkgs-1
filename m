From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: 0.4.1 -> 1.0.0
Date: Fri, 08 Nov 2024 18:41:48 +0000
Message-ID: <353023.rc1834893576@nixpkgs.nixlore.dev>
In-Reply-To: <353023.patch.80335810c8c6@nixpkgs.nixlore.dev>
References: <353023@nixpkgs.nixlore.dev> <353023.patch.80335810c8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353023#discussion_r1834893576
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-rs/package.nix b/pkgs/by-name/wl/wl-gammarelay-rs/package.nix
> @@ -28,6 +28,6 @@ rustPlatform.buildRustPackage rec {
>      license = lib.licenses.gpl3Plus;
>      mainProgram = "wl-gammarelay-rs";
>      maintainers = with lib.maintainers; [ quantenzitrone ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
    badPlatforms = lib.platforms.darwin;
```
