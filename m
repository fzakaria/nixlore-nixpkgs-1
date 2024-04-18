From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wljoywake: init at 0.3
Date: Thu, 18 Apr 2024 10:57:51 +0000
Message-ID: <281746.rc1570488808@nixpkgs.nixlore.dev>
In-Reply-To: <281746@nixpkgs.nixlore.dev>
References: <281746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281746#discussion_r1570488808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/wljoywake/default.nix b/pkgs/tools/games/wljoywake/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    udev
> +    wayland
> +    wayland-protocols
> +    wayland-scanner

wayland-scanner goes to nativeBuildInputs
