From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 26 Jul 2024 23:43:30 +0000
Message-ID: <326623.rc1693693800@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693659154@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693659154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693693800
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/patches/0002-customizable-installation-paths.patch b/pkgs/by-name/op/openvpn3/patches/0002-customizable-installation-paths.patch
> @@ -0,0 +1,86 @@
> [...]
> +--- a/src/configmgr/meson.build
> ++++ b/src/configmgr/meson.build
> +@@ -55,4 +55,4 @@ configure_file(
> + # Create the configs directory for persistent configuration profiles
> + # NOTE: Can be replaced with install_emptydir() when Meson 0.60 or newer
> + #       is available on all supported distros
> +-meson.add_install_script('sh','-c', 'mkdir -p $DESTDIR@0@'.format(openvpn3_statedir / 'configs'))
> ++# meson.add_install_script('sh','-c', 'mkdir -p $DESTDIR@0@'.format(openvpn3_statedir / 'configs'))

All done
