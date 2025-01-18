From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-tui: init at v1.0.5
Date: Sat, 18 Jan 2025 19:10:18 +0000
Message-ID: <374176.rc1921135619@nixpkgs.nixlore.dev>
In-Reply-To: <374176.patch.264c9db86d74@nixpkgs.nixlore.dev>
References: <374176@nixpkgs.nixlore.dev> <374176.patch.264c9db86d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374176#discussion_r1921135619
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    maintainers = with lib.maintainers; [ GKHWB ];
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    openssl
> +    mpv
> +  ];

Move these above the `meta` attribute, please.
