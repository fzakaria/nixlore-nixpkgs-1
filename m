From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Sun, 19 Jan 2025 06:50:17 +0000
Message-ID: <373891.rc1921484863@nixpkgs.nixlore.dev>
In-Reply-To: <373891.rc1919891899@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev> <373891.rc1919891899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#discussion_r1921484863
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -1,84 +1,103 @@
> [...]
> +  withMan ? true,
> +  withSELinuxModule ? false,
> +  withSeccomp ? true,
> +  withSystemHelper ? true,
> +  withSystemd ? true,
> +  withWaylandSecurityContext ? true,
> +  withXAuth ? true,
> +  withZstd ? true,

Fair

I've only left the doc options, selinux/systemd support (for any other systems/nixos derivatives that may ((not)) support them otherwise), and the auto sideloading feature. Most of these are simple toggles both here and internally, so I don't think they need much testing
