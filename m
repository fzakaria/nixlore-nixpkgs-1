From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashell: init at 0.3.1
Date: Mon, 06 Jan 2025 06:51:20 +0000
Message-ID: <366601.rc1903742063@nixpkgs.nixlore.dev>
In-Reply-To: <366601.patch.c6f2f8b736c3@nixpkgs.nixlore.dev>
References: <366601@nixpkgs.nixlore.dev> <366601.patch.c6f2f8b736c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366601#discussion_r1903742063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/ashell --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath libs}
> +  '';
> +
> +  meta = {
> +    description = "A ready to go Wayland status bar for Hyprland";

Please strip the A in the beginning
