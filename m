From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Thu, 06 Mar 2025 23:19:38 +0000
Message-ID: <387750.rc1984178055@nixpkgs.nixlore.dev>
In-Reply-To: <387750.patch.213e90413c02@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev> <387750.patch.213e90413c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#discussion_r1984178055
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    cp dist/PixelFlasher $out/bin/${pname}
> +    cp images/icon-64.png $out/share/icons/hicolor/64x64/apps/${pname}.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Pixel™ phone flashing GUI utility with features.";

done
