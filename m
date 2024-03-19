From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Tue, 19 Mar 2024 11:42:55 +0000
Message-ID: <296950.rc1530206718@nixpkgs.nixlore.dev>
In-Reply-To: <296950.rc1530185057@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev> <296950.rc1530185057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#discussion_r1530206718
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc-bittorrent/package.nix b/pkgs/by-name/vl/vlc-bittorrent/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    autoconf-archive
> +    autoreconfHook
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    boost
> +    libtool

Apparently it builds and works just fine without explicitly adding it anywhere. It seems `libtool` is already included by `autoreconfHook`.
