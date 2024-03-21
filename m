From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv-osc-modern, modernx, modernx-zydezu: init
Date: Thu, 21 Mar 2024 08:35:26 +0000
Message-ID: <296835.rc1533431230@nixpkgs.nixlore.dev>
In-Reply-To: <296835.patch.ac1be15e00df@nixpkgs.nixlore.dev>
References: <296835@nixpkgs.nixlore.dev> <296835.patch.ac1be15e00df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296835#discussion_r1533431230
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/modernx-zydezu.nix b/pkgs/applications/video/mpv/scripts/modernx-zydezu.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/share/fonts
> +    cp -r *.ttf $out/share/fonts
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A modern OSC UI replacement for MPV that retains the functionality of the default OSC.";

Same here.
