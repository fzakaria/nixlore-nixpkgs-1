From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Fri, 03 Jan 2025 08:51:01 +0000
Message-ID: <367972.rc1901577765@nixpkgs.nixlore.dev>
In-Reply-To: <367972.rc1901318850@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev> <367972.rc1901318850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#discussion_r1901577765
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    mkdir -p $out/local/bin
> +    cp ../deploy/data/linux/client/bin/update-resolv-conf.sh $out/local/bin/
> +    # install .desktop item
> +    mkdir -p $out/share/applications
> +    cp ../AppDir/AmneziaVPN.desktop $out/share/applications/
> +    # install icon
> +    mkdir -p $out/share/pixmaps/
> +    cp ../deploy/data/linux/AmneziaVPN.png $out/share/pixmaps/

Is this ok? I don't want `update-resolv-conf.sh` to be in `bin/` because this script is not intended to be used outside the package
