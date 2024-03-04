From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: add wrapGAppsHook
Date: Mon, 04 Mar 2024 21:26:38 +0000
Message-ID: <293007.rc1511820185@nixpkgs.nixlore.dev>
In-Reply-To: <293007.patch.04d472103c0e@nixpkgs.nixlore.dev>
References: <293007@nixpkgs.nixlore.dev> <293007.patch.04d472103c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293007#discussion_r1511820185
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

Aren't the binaries now double wrapped?
