From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] interstellar: init at 0.9.3
Date: Sat, 14 Jun 2025 18:40:17 +0000
Message-ID: <416560.rc2147127766@nixpkgs.nixlore.dev>
In-Reply-To: <416560.rc2147032392@nixpkgs.nixlore.dev>
References: <416560@nixpkgs.nixlore.dev> <416560.rc2147032392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416560#discussion_r2147127766
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +        libuchardet
> +        libunwind
> +        libva
> +        libvdpau
> +        lua
> +        mpv
> +        mujs
> +        nv-codec-headers-12

interesting. ok i'll remove everything that does not completely break the build process and see how that goes.
