From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprscreenshot: init at 0.1.0
Date: Tue, 08 Dec 2026 10:16:39 +0000
Message-ID: <599005.rc4839187454@nixpkgs.nixlore.dev>
In-Reply-To: <599005.patch.081b2547a3ae@nixpkgs.nixlore.dev>
References: <599005@nixpkgs.nixlore.dev> <599005.patch.081b2547a3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599005#discussion_r4839187454
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208101639.PKF2XaXJGHWoJZlwiOSx4outk2f7-EKl7qe7o6poIxs@z>

> diff --git a/pkgs/by-name/hy/hyprscreenshot/package.nix b/pkgs/by-name/hy/hyprscreenshot/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    patchelf --add-rpath ${lib.makeLibraryPath [ tesseract ]} $out/bin/.hyprscreenshot-wrapped
> +  '';
> +
> +  meta = {
> +    description = "Screenshot utility for Wayland";
> +    homepage = "https://github.com/hyprwm/hyprscreenshot";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ r1w1s1 ];

Please also add `teams = [ lib.teams.hyprland ]`.
