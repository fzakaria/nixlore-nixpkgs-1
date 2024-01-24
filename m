From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.1102 -> 1.1.1154
Date: Wed, 24 Jan 2024 10:21:31 +0000
Message-ID: <278605.rc1464685549@nixpkgs.nixlore.dev>
In-Reply-To: <278605.patch.3ff38271a9ca@nixpkgs.nixlore.dev>
References: <278605@nixpkgs.nixlore.dev> <278605.patch.3ff38271a9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278605#discussion_r1464685549
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/default.nix b/pkgs/applications/emulators/ryujinx/default.nix
> @@ -113,7 +113,7 @@ buildDotnetModule rec {
>      install -D ../misc/Logo.svg $out/share/icons/hicolor/scalable/apps/Ryujinx.svg
>  
>      substituteInPlace $out/share/applications/Ryujinx.desktop \
> -      --replace "Ryujinx %f" "$out/bin/Ryujinx %f"
> +      --replace "Ryujinx.sh %f" "$out/bin/Ryujinx %f"

(After installing Ryujinx.sh)
Is there any point in keeping the `substituteInPlace`?
