From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hypridle: init at 0.1.0, hyprlang: 0.3.2 -> 0.4.0
Date: Sun, 18 Feb 2024 10:52:16 +0000
Message-ID: <289630.rc1493736869@nixpkgs.nixlore.dev>
In-Reply-To: <289630.patch.1a20d3660fa2@nixpkgs.nixlore.dev>
References: <289630@nixpkgs.nixlore.dev> <289630.patch.1a20d3660fa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289630#discussion_r1493736869
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypridle/package.nix b/pkgs/by-name/hy/hypridle/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    wayland
> +    wayland-protocols
> +    hyprlang
> +    sdbus-cpp
> +    systemd
> +  ];
> +
> +  meta = with lib; {

Just a nit, but maybe use `lib.` instead of `with lib;`.
