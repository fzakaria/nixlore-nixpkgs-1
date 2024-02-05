From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:30:41 +0000
Message-ID: <286522.rc1478619751@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.ce77225e21f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478619751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +mkKdeDerivation {
> +  pname = "kdeconnect-kde";
> +
> +  extraNativeBuildInputs = [pkg-config];
> +  extraBuildInputs = [qtconnectivity qtmultimedia qtwayland wayland wayland-protocols libfakekey];
> +
> +  extraCmakeFlags = [
> +    "-DQtWaylandScanner_EXECUTABLE=${qtwayland}/libexec/qtwaylandscanner"

Isn't wayland-scanner in the package named like that?
