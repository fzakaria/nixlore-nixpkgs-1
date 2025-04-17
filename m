From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvlc: build reproducibly
Date: Thu, 17 Apr 2025 11:02:07 +0000
Message-ID: <396853.rc2048719548@nixpkgs.nixlore.dev>
In-Reply-To: <396853.patch.62401333cb79@nixpkgs.nixlore.dev>
References: <396853@nixpkgs.nixlore.dev> <396853.patch.62401333cb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396853#discussion_r2048719548
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
> @@ -245,6 +245,8 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://code.videolan.org/videolan/vlc/-/commit/ba5dc03aecc1d96f81b76838f845ebde7348cf62.diff";
>        hash = "sha256-s6AI9O0V3AKOyw9LbQ9CgjaCi5m5+nLacKNLl5ZLC6Q=";
>      })
> +    # make the plugins.dat file generation reproducible

maybe add a link to https://code.videolan.org/videolan/vlc/-/merge_requests/7149 here?
