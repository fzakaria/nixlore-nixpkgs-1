From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Thu, 10 Oct 2024 15:01:56 +0000
Message-ID: <346463.rc1795634189@nixpkgs.nixlore.dev>
In-Reply-To: <346463.rc1794202697@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.rc1794202697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1795634189
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    SDL2
> +    xorg.libX11
> +    xorg.libXi
> +    xorg.libXcursor
> +    xorg.libXfixes
> +    libGL
> +    dbus.lib
> +    libcap.lib

removed `dbus` as is was only needed for the statically linked SDL2. And `libcap`  I do not even remember why I added it all.
