From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Fri, 18 Jul 2025 11:13:11 +0000
Message-ID: <386708.rc2215784684@nixpkgs.nixlore.dev>
In-Reply-To: <386708.rc2190832565@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev> <386708.rc2190832565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#discussion_r2215784684
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trakkr/package.nix b/pkgs/by-name/tr/trakkr/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    export TRAKKR_CUSTOM_JOURNAL_LOCATION="\$TRAKKR_CUSTOM_JOURNAL_LOCATION"
> +
> +    '${electron_36}/bin/electron' $out/share/lib/Trakkr/resources/app.asar \
> +      \''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} \
> +      --disable-gpu \
> +      --disable-gpu-rendering \
> +      \$@
> +    EOF

Ok, I'll look into it
