From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Seadrive
Date: Tue, 23 Apr 2024 08:00:13 +0000
Message-ID: <303872.rc1575819618@nixpkgs.nixlore.dev>
In-Reply-To: <303872.rc1575447745@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev> <303872.rc1575447745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872#discussion_r1575819618
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    qt5.qttools
> +    extra-cmake-modules
> +  ];
> +  buildInputs = [
> +    libsepol
> +    seadrive-fuse
> +    qt5.qtwebengine
> +  ] ++ seadrive-fuse.buildInputs;

Oh. I see that...

It's still not clear if they are superset because of a coincidence or because that is semantically what it happening in the underlying build system

I'd have to check upstream, but I won't have time today
