From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 22 Jul 2024 07:23:08 +0000
Message-ID: <326623.rc1686084664@nixpkgs.nixlore.dev>
In-Reply-To: <326623.r2190810236@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.r2190810236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1686084664
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/patches/0001-customizable-asio-path.patch b/pkgs/by-name/op/openvpn3/patches/0001-customizable-asio-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -68,7 +68,7 @@ endif
> + #
> + #  Setup additional include header dirs
> + #
> +-asio_inc = get_option('asio_path') / 'asio' / 'include'
> ++asio_inc = get_option('asio_path') / 'include'

Can you explain this part to me? I'm not really sure what this Meson syntax means, haha.
