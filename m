From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Mon, 16 Jun 2025 14:23:32 +0000
Message-ID: <417048.rc2150145656@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2149132822@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2149132822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2150145656
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
> @@ -1,26 +1,187 @@
> [...]
> +  pango,
> +  cairo,
> +  pixman,
> +  libsecret,
> +  electron,
> +  xcbuild,
> +  buildPackages,
> +  callPackage,

made the change
