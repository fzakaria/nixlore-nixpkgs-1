From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responsively-app: init at 1.15.0
Date: Sun, 28 Apr 2024 13:21:38 +0000
Message-ID: <307444.rc1582157713@nixpkgs.nixlore.dev>
In-Reply-To: <307444.rc1582157376@nixpkgs.nixlore.dev>
References: <307444@nixpkgs.nixlore.dev> <307444.rc1582157376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307444#discussion_r1582157713
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/responsively-desktop/package.nix b/pkgs/by-name/re/responsively-desktop/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/responsivelyapp.png \
> +      $out/share/icons/hicolor/512x512/apps/responsivelyapp.png
> +    substituteInPlace $out/share/applications/responsivelyapp.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';
> +
> +  meta = {
> +    description = "A modified web browser that helps in responsive web development. A web developer's must have dev-tool.";

fixed in https://github.com/NixOS/nixpkgs/pull/307444/commits/a932fd3bc9f0b5fac25938d427708b416ee4c512
