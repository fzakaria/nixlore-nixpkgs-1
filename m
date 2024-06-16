From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gupax: init at 1.3.8
Date: Sun, 16 Jun 2024 01:55:15 +0000
Message-ID: <319461.rc1641593443@nixpkgs.nixlore.dev>
In-Reply-To: <319461.patch.e4acc3d03509@nixpkgs.nixlore.dev>
References: <319461@nixpkgs.nixlore.dev> <319461.patch.e4acc3d03509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319461#discussion_r1641593443
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gupax/package.nix b/pkgs/by-name/gu/gupax/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  runtimeDependencies = [
> +    libglvnd # libEGL.so
> +    libxkbcommon # libxkbcommon.so
> +    vulkan-loader # libvulkan.so
> +    wayland # libwayland-client.so
> +    xorg.libX11 # libX11.so
> +    xorg.libXcursor # libXcursor.so
> +    xorg.libXi # libXi.so

Are these linux-specific dependencies?
