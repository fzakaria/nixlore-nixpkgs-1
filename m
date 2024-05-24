From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plexamp: 4.8.3 -> 4.10.1
Date: Fri, 24 May 2024 06:24:37 +0000
Message-ID: <313788.rc1612893889@nixpkgs.nixlore.dev>
In-Reply-To: <313788.rc1612743842@nixpkgs.nixlore.dev>
References: <313788@nixpkgs.nixlore.dev> <313788.rc1612743842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313788#discussion_r1612893889
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -2,24 +2,25 @@
> [...]
>    inherit pname version src;
>  
>    extraInstallCommands = ''
>      install -m 444 -D ${appimageContents}/plexamp.desktop $out/share/applications/plexamp.desktop
> -    install -m 444 -D ${appimageContents}/plexamp.png \
> -      $out/share/icons/hicolor/512x512/apps/plexamp.png
> +    install -m 444 -D ${appimageContents}/plexamp.svg \
> +      $out/share/icons/hicolor/512x512/apps/plexamp.svg

Please read https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html
