From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Filius - Computer Network Simulator.
Date: Wed, 26 Jun 2024 10:29:12 +0000
Message-ID: <318005.rc1654552932@nixpkgs.nixlore.dev>
In-Reply-To: <318005@nixpkgs.nixlore.dev>
References: <318005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1654552932
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    install -Dm444 ${icon128} $out/share/icons/hicolor/128x128/apps/filius.png
> +    install -Dm444 ${icon16} $out/share/icons/hicolor/16x16/apps/filius.ico
> +    install -Dm444 ${icon32} $out/share/icons/hicolor/32x32/apps/filius.ico

> The supported image file formats are PNG, XPM and SVG
>
> -- <https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html#file_formats>
