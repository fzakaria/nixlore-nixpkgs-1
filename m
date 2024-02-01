From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.1102 -> 1.1.1154
Date: Thu, 01 Feb 2024 05:53:25 +0000
Message-ID: <278605.rc1473827966@nixpkgs.nixlore.dev>
In-Reply-To: <278605.rc1464685549@nixpkgs.nixlore.dev>
References: <278605@nixpkgs.nixlore.dev> <278605.rc1464685549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278605#discussion_r1473827966
X-GitHub-Login: lasers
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

@SuperSamus I created separate launchers and wrappers to deal with this. Plz review.
