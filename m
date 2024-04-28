From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: build from source
Date: Sun, 28 Apr 2024 13:14:50 +0000
Message-ID: <306292.rc1582156288@nixpkgs.nixlore.dev>
In-Reply-To: <306292.patch.866e047b0b6b@nixpkgs.nixlore.dev>
References: <306292@nixpkgs.nixlore.dev> <306292.patch.866e047b0b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306292#discussion_r1582156288
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -1,49 +1,93 @@
> [...]
> +      --add-flags "--enable-preview" \
> +      --add-flags "-Dfile.encoding=UTF-8" \
> +      --add-flags "-XX:+UseShenandoahGC" \
> +      --add-flags "-XX:ShenandoahGCHeuristics=compact" \
> +      --add-flags "-XX:+UseStringDeduplication" \
> +      --add-flags "-XX:MaxRAMPercentage=50.0" \
> +      --add-flags "--add-opens java.desktop/sun.awt.X11=ALL-UNNAMED" \
> +      --add-flags "-DexternalUpdateCheck" \

Does this enable or disable update checks in the app itself?
