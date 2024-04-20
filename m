From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpv: 0.37.0 -> 0.38.0
Date: Sat, 20 Apr 2024 17:47:42 +0000
Message-ID: <304349.rc1573354193@nixpkgs.nixlore.dev>
In-Reply-To: <304349.patch.6ee4b2de1a5c@nixpkgs.nixlore.dev>
References: <304349@nixpkgs.nixlore.dev> <304349.patch.6ee4b2de1a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304349#discussion_r1573354193
X-GitHub-Login: SuperSandro2000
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

I think the ordering here served a purpose and keeping it is worthwile the effort.
