From: "Anillc" <Anillc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gjs-osk: init at unstable-2024-09-24
Date: Wed, 06 Nov 2024 10:46:28 +0000
Message-ID: <353698.rc1830805561@nixpkgs.nixlore.dev>
In-Reply-To: <353698.rc1830616825@nixpkgs.nixlore.dev>
References: <353698@nixpkgs.nixlore.dev> <353698.rc1830616825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353698#discussion_r1830805561
X-GitHub-Login: Anillc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/gjs-osk/default.nix b/pkgs/desktops/gnome/extensions/gjs-osk/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    runHook postPatch
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    DIR=$out/share/gnome-shell/extensions
> +    mkdir -p $DIR
> +    cp -r ${uuid} $DIR

Sorry, I only tested on the automatically packaged version with overriding before. Now I have compiled and tested it.
