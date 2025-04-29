From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: 11.5.5 -> 12.3.1
Date: Tue, 29 Apr 2025 22:02:07 +0000
Message-ID: <402709.rc2067492143@nixpkgs.nixlore.dev>
In-Reply-To: <402709.rc2066224698@nixpkgs.nixlore.dev>
References: <402709@nixpkgs.nixlore.dev> <402709.rc2066224698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402709#discussion_r2067492143
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
> @@ -45,6 +46,13 @@ buildDotnetModule rec {
> [...]
>      glew
> +    xorg.libX11
> +    xorg.libXrandr
> +    xorg.libXi
> +    xorg.libICE
> +    xorg.libSM
> +    xorg.libXcursor
> +    xorg.libXext

So, could you remove those that are unneeded?
I believe ICE and SM can be removed.
If you think the other new deps are actually improve the package, then you can keep those.
