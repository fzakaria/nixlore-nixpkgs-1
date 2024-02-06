From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 06 Feb 2024 22:22:54 +0000
Message-ID: <286522.rc1480611060@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478602524@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478602524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1480611060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +        taglib
> +        wayland
> +        wayland-protocols
> +        zxing-cpp
> +        ;
> +
> +      # Alias to match metadata
> +      kquickimageeditor = self.kquickimageedit;

So far we solved it by adding the aliases conditional into every subset. Not perfect but better than nothing.
