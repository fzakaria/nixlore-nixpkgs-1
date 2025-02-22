From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-studio: 1.1.7 -> 3.0.6 + fixes
Date: Sat, 22 Feb 2025 21:31:48 +0000
Message-ID: <383768.rc1966606569@nixpkgs.nixlore.dev>
In-Reply-To: <383768.patch.e75791d411f7@nixpkgs.nixlore.dev>
References: <383768@nixpkgs.nixlore.dev> <383768.patch.e75791d411f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383768#discussion_r1966606569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serial-studio/package.nix b/pkgs/by-name/se/serial-studio/package.nix
> @@ -2,34 +2,44 @@
> [...]
> +    qt6.qtconnectivity
> +    qt6.qttools
> +    qt6.qtserialport
> +    qt6.qtpositioning
> +  ];
> +
> +  patches = [
> +    ./0001-CMake-Deploy-Fix.patch

Would be cool if we could upstream those patches for the next release.
