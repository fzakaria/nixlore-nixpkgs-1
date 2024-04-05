From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Fri, 05 Apr 2024 12:09:42 +0000
Message-ID: <292338.rc1553514910@nixpkgs.nixlore.dev>
In-Reply-To: <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev> <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#discussion_r1553514910
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    wayland
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications $out/share/pixmaps
> +
> +    cp assets/gpustat.desktop $out/share/applications
> +    cp assets/icon_* $out/share/pixmaps

It is recommended that you change the name of the installed icon to a name specific to the application. Of course, the icon in the .desktop file also needs to be changed.
