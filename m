From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.webtorrent-mpv-hook: 1.4.1 -> 1.4.4
Date: Tue, 22 Oct 2024 13:17:14 +0000
Message-ID: <350461.rc1810711529@nixpkgs.nixlore.dev>
In-Reply-To: <350461.patch.dd8cd28bd934@nixpkgs.nixlore.dev>
References: <350461@nixpkgs.nixlore.dev> <350461.patch.dd8cd28bd934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350461#discussion_r1810711529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix b/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
> @@ -4,18 +4,79 @@
> [...]
> +  pkg-config,
> +  openssl,
> +  libdatachannel,
> +  plog,
>  }:
>  
> +let
> +  # Modified from pkgs/by-name/ht/httptoolkit-server/package.nix

Why do we copy this instead of making it a real package or using overrides?
