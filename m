From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sniffnet: add libxkbcommon to rpath
Date: Mon, 05 Aug 2024 16:08:10 +0000
Message-ID: <332383.rc1704350106@nixpkgs.nixlore.dev>
In-Reply-To: <332383.patch.7128e2533ddd@nixpkgs.nixlore.dev>
References: <332383@nixpkgs.nixlore.dev> <332383.patch.7128e2533ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332383#discussion_r1704350106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffnet/default.nix b/pkgs/applications/networking/sniffnet/default.nix
> @@ -40,6 +41,7 @@ rustPlatform.buildRustPackage rec {
>      xorg.libXcursor
>      xorg.libXi
>      xorg.libXrandr
> +    libxkbcommon

```suggestion
```
this is unused right? it does not influence postFixup in any way
