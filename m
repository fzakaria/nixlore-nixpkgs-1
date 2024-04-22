From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtklock: 2.1.0 -> 3.0.0; gtk-session-lock: init at 0.2.0
Date: Mon, 22 Apr 2024 15:53:41 +0000
Message-ID: <305361.rc1574997902@nixpkgs.nixlore.dev>
In-Reply-To: <305361.patch.8ff422e5d541@nixpkgs.nixlore.dev>
References: <305361@nixpkgs.nixlore.dev> <305361.patch.8ff422e5d541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305361#discussion_r1574997902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-session-lock/package.nix b/pkgs/by-name/gt/gtk-session-lock/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pkg-config
> +    gobject-introspection
> +    vala
> +  ];
> +
> +  buildInputs = [
> +    gtk3
> +    wayland-scanner

Doesn't Wayland-scanner go to nativeBuildInputs?
