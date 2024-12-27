From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaylock, swaybg: apply wrapGAppsHook for gdk-pixbuf to work
Date: Fri, 27 Dec 2024 17:24:59 +0000
Message-ID: <355180.rc1898634453@nixpkgs.nixlore.dev>
In-Reply-To: <355180.patch.4b301add250c@nixpkgs.nixlore.dev>
References: <355180@nixpkgs.nixlore.dev> <355180.patch.4b301add250c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355180#discussion_r1898634453
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock/package.nix b/pkgs/by-name/sw/swaylock/package.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>    depsBuildBuild = [ pkg-config ];
> -  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner ];
> +  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner wrapGAppsHook ];

```suggestion
  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner wrapGAppsHook4 ];
```
