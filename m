From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] android-translation-layer: init at 0-unstable-2025-07-14
Date: Thu, 26 Dec 2024 12:50:56 +0000
Message-ID: <357220.rc1897902170@nixpkgs.nixlore.dev>
In-Reply-To: <357220.patch.ca255779a78f@nixpkgs.nixlore.dev>
References: <357220@nixpkgs.nixlore.dev> <357220.patch.ca255779a78f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357220#discussion_r1897902170
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-translation-layer/package.nix b/pkgs/by-name/an/android-translation-layer/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  #installPhase = ''
> +  #  DESTDIR="$out" MESON_INSTALL_PREFIX="" meson install
> +    # mv $out/usr/local/* $out
> +    # rm -rf $out/usr
> +    #wrapProgram $out/usr/local/bin/android-translation-layer \
> +    #  --prefix PATH : #$#{art_standalone}/bin \
> +    #  --prefix LD_LIBRARY_PATH : #$#{bionic_translation}/lib:#$#{art_standalone}/lib/art:#$#{art_standalone}/lib/java/dex/art/natives:$out/usr/local/lib:$out/usr/local/lib/java/dex/android_translation_layer/natives:#$#{opensles}/lib

Does it actually run without this wrapper?
