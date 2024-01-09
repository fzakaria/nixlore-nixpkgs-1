From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlvncc: init at unstable-2023-01-05
Date: Tue, 09 Jan 2024 20:45:51 +0000
Message-ID: <279449.rc1446596340@nixpkgs.nixlore.dev>
In-Reply-To: <279449.rc1446454200@nixpkgs.nixlore.dev>
References: <279449@nixpkgs.nixlore.dev> <279449.rc1446454200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279449#discussion_r1446596340
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    libgcrypt
> +    libjpeg
> +    libpng
> +    libxkbcommon
> +    lzo
> +    mesa
> +    openssl
> +    pkg-config

Thanks! Adressed in https://github.com/NixOS/nixpkgs/commit/51847f6b4998a2071ea9d86fb7b682b41d6d65e2.
