From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: init at 1.0.0
Date: Fri, 13 Dec 2024 06:09:02 +0000
Message-ID: <302781.rc1883350281@nixpkgs.nixlore.dev>
In-Reply-To: <302781.rc1883333475@nixpkgs.nixlore.dev>
References: <302781@nixpkgs.nixlore.dev> <302781.rc1883333475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302781#discussion_r1883350281
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    cp -r $src/* $out/opt/
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # Link the application in $out/bin away from contents of `preInstall`
> +    ln -s "$out/opt/Nextcloud Talk-linux-x64" $out/bin/nextcloud-talk-desktop

Thanks for the catch
