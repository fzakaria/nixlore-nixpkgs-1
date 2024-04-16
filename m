From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fgqcanvas: Init at 0.1
Date: Tue, 16 Apr 2024 16:50:41 +0000
Message-ID: <303714.rc1567679555@nixpkgs.nixlore.dev>
In-Reply-To: <303714.patch.c34da8426192@nixpkgs.nixlore.dev>
References: <303714@nixpkgs.nixlore.dev> <303714.patch.c34da8426192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303714#discussion_r1567679555
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fg/fgqcanvas/package.nix b/pkgs/by-name/fg/fgqcanvas/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://sourceforge.net/p/flightgear/flightgear/ci/next/tree/utils/fgqcanvas/README.md";
> +    description = "A Qt-based remote canvas application for FlightGear";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;

same as for littlenavmap, d'ya know for sure it only works on linux?
