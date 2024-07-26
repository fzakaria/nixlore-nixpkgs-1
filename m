From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse_m908: init at 3.4
Date: Fri, 26 Jul 2024 21:34:23 +0000
Message-ID: <326060.rc1693624469@nixpkgs.nixlore.dev>
In-Reply-To: <326060.patch.0c9432431565@nixpkgs.nixlore.dev>
References: <326060@nixpkgs.nixlore.dev> <326060.patch.0c9432431565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326060#discussion_r1693624469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse_m908/package.nix b/pkgs/by-name/mo/mouse_m908/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      $out/share/doc/mouse_m908 \
> +      $out/lib/udev/rules.d
> +
> +    cp mouse_m908 $out/bin/mouse_m908 && \
> +    cp mouse_m908.rules $out/lib/udev/rules.d && \
> +    cp examples/* $out/share/doc/mouse_m908 && \
> +    cp README.md $out/share/doc/mouse_m908 && \
> +    cp keymap.md $out/share/doc/mouse_m908 && \

Using && here just makes things complicated.
