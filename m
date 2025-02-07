From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyeda: init at 6.5.46
Date: Fri, 07 Feb 2025 23:04:54 +0000
Message-ID: <378880.rc1947299846@nixpkgs.nixlore.dev>
In-Reply-To: <378880.r2603023613@nixpkgs.nixlore.dev>
References: <378880@nixpkgs.nixlore.dev> <378880.r2603023613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378880#discussion_r1947299846
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easyeda/package.nix b/pkgs/by-name/ea/easyeda/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}:$out/opt/easyeda \
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
> +  '';
> +  meta = {
> +    description = "EasyEDA Std Edition";
> +    homepage = "https://easyeda.com/";
> +    mainProgram = "easyeda";

add changelog
