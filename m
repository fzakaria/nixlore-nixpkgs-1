From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hybridbar: init at 0.4.9
Date: Tue, 05 Nov 2024 20:34:33 +0000
Message-ID: <353456.rc1829968264@nixpkgs.nixlore.dev>
In-Reply-To: <353456.rc1829552324@nixpkgs.nixlore.dev>
References: <353456@nixpkgs.nixlore.dev> <353456.rc1829552324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353456#discussion_r1829968264
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/HybridBar/package.nix b/pkgs/by-name/hy/HybridBar/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    gtk3
> +    glib
> +    pango
> +    cairo
> +  ];
> +
> +  meta = {
> +    description = "A status bar focused on wlroots Wayland compositors";

Nonetheless articles at the beginning should be removed.
