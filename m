From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 12 Dec 2023 02:43:58 +0000
Message-ID: <273641.rc1423340284@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1423320414@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1423320414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1423340284
X-GitHub-Login: CarlosCraveiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/simulide/default.nix b/pkgs/applications/science/electronics/simulide/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    postBuild = ''
> +      mkdir -p $out/share/pixmaps/ $out/share/applications
> +      cp ${appimage-contents}/simulide.png $out/share/pixmaps
> +      cp ${desktopItem}/share/applications/* $out/share/applications/
> +    '';
> +
> +    meta = with lib; {

Thanks for the suggestion! I applied the changes and now it's working!!
