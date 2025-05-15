From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix could not find the Qt platform plugin xcb/wayland
Date: Thu, 15 May 2025 11:15:54 +0000
Message-ID: <406915.rc2090932900@nixpkgs.nixlore.dev>
In-Reply-To: <406915.patch.60e60c3ff71c@nixpkgs.nixlore.dev>
References: <406915@nixpkgs.nixlore.dev> <406915.patch.60e60c3ff71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406915#discussion_r2090932900
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -98,6 +98,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      patchelf
>      makeWrapper
> +    qt5.wrapQtAppsHook
>    ];
>  
>    dontWrapQtApps = true;

cc @Aleksanaa
