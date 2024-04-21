From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Sun, 21 Apr 2024 02:47:02 +0000
Message-ID: <304349.rc1573544892@nixpkgs.nixlore.dev>
In-Reply-To: <304349.rc1573354193@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev> <304349.rc1573354193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#discussion_r1573544892
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -1,103 +1,134 @@
> [...]
> +  vulkan-loader,
> +  wayland,
> +  wayland-protocols,
> +  wayland-scanner,
> +  xcbuild,
> +  zimg,
>  
> -, waylandSupport ? stdenv.isLinux

I don't believe so.
The flags are self-explanatory, and the code below exposes their purpose.
