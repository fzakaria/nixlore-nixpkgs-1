From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: add wrapGAppsHook
Date: Tue, 05 Mar 2024 18:27:28 +0000
Message-ID: <293007.rc1513311231@nixpkgs.nixlore.dev>
In-Reply-To: <293007.rc1511820185@nixpkgs.nixlore.dev>
References: <293007@nixpkgs.nixlore.dev> <293007.rc1511820185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293007#discussion_r1513311231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
> @@ -95,6 +96,7 @@ clangStdenv.mkDerivation rec {
>      python3
>      libsForQt5.qt5.wrapQtAppsHook
>      llvmPackages.bintools
> +    wrapGAppsHook

See https://github.com/NixOS/nixpkgs/blob/0cfd293af3249b214085553e0ef053141f32099a/doc/languages-frameworks/gnome.section.md#when-using-wrapgappshook-with-special-derivers-you-can-end-up-with-double-wrapped-binaries-ssec-gnome-common-issues-double-wrapped on how to do that
