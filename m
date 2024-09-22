From: "lgbishop" <lgbishop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammarelay-applet: init at 0.1.4
Date: Sun, 22 Sep 2024 13:49:25 +0000
Message-ID: <343679.rc1770559761@nixpkgs.nixlore.dev>
In-Reply-To: <343679.rc1770320841@nixpkgs.nixlore.dev>
References: <343679@nixpkgs.nixlore.dev> <343679.rc1770320841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343679#discussion_r1770559761
X-GitHub-Login: lgbishop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-applet/package.nix b/pkgs/by-name/wl/wl-gammarelay-applet/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --add-rpath ${
> +        lib.makeLibraryPath [
> +          wayland
> +          libxkbcommon
> +          fontconfig
> +        ]
> +      }
> +  '';

Done: [https://github.com/lgbishop/nixpkgs/commit/a7f456d07e52b6b54fe655e0f6e003e2afe57331](url)
