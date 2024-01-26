From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubioath-flutter: 6.2.0 -> 6.3.1
Date: Fri, 26 Jan 2024 08:52:05 +0000
Message-ID: <283627.rc1467371260@nixpkgs.nixlore.dev>
In-Reply-To: <283627.patch.ad38e641cdd2@nixpkgs.nixlore.dev>
References: <283627@nixpkgs.nixlore.dev> <283627.patch.ad38e641cdd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283627#discussion_r1467371260
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
> @@ -60,16 +56,16 @@ flutter.buildFlutterApplication rec {
>      # Symlink binary.
>      ln -sf "$out/app/authenticator" "$out/bin/yubioath-flutter"
>  
> -    # Needed for QR scanning to work.

Might be helpful to keep this comment and add it before the `extraWrapProgramArgs`.
