From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-audio-idle-inhibit: init at unstable-2023-08-09
Date: Sun, 19 Nov 2023 06:26:19 +0000
Message-ID: <265755.rc1398331852@nixpkgs.nixlore.dev>
In-Reply-To: <265755.rc1398274002@nixpkgs.nixlore.dev>
References: <265755@nixpkgs.nixlore.dev> <265755.rc1398274002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265755#discussion_r1398331852
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +, pkg-config
> +, libpulseaudio
> +, wayland
> +, wayland-protocols
> +}:
> +stdenv.mkDerivation {
> +  pname = "sway-audio-idle-inhibit";
> +  version = "0.1.1-unstable-2023-08-09";

Why this change because as far as I've read when there is a version tag that should also be part of the version? It's actually mentioned under the conventions section here: [https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)

Just asking so I can learn from it (:

**EDIT**
It actually also states that the version must start with a digit.
