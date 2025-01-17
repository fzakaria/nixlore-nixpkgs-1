From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Fri, 17 Jan 2025 10:27:58 +0000
Message-ID: <373891.rc1919891899@nixpkgs.nixlore.dev>
In-Reply-To: <373891.patch.ae96b319207d@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev> <373891.patch.ae96b319207d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#discussion_r1919891899
X-GitHub-Login: SuperSandro2000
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

Are we sure we want that many new options? Why do we need them? Who tests variation of them?
