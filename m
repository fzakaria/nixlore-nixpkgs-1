From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-luminous: init at 0.1.8
Date: Thu, 01 May 2025 11:45:33 +0000
Message-ID: <389933.rc2070182665@nixpkgs.nixlore.dev>
In-Reply-To: <389933.rc2070163638@nixpkgs.nixlore.dev>
References: <389933@nixpkgs.nixlore.dev> <389933.rc2070163638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389933#discussion_r2070182665
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  meson,
> +  ninja,
> +  rustc,
> +  cargo,
> +  libclang,
> +  clang,

My bad, Fixed it!
