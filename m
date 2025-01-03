From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Fri, 03 Jan 2025 07:45:43 +0000
Message-ID: <367972.rc1901537942@nixpkgs.nixlore.dev>
In-Reply-To: <367972.rc1901318997@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev> <367972.rc1901318997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#discussion_r1901537942
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +
> +  buildInputs = [
> +    libsecret
> +    qt6.qtbase
> +    qt6.qttools
> +    kdePackages.qtremoteobjects
> +    kdePackages.qtsvg
> +    kdePackages.qt5compat

`qt5compat` is a compatibility layer to port api from qt5 to qt6 and it is needed by application
