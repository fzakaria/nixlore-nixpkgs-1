From: "alex-spataru" <alex-spataru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serial-studio: 1.1.7 -> 3.0.6 + fixes
Date: Tue, 04 Mar 2025 15:01:34 +0000
Message-ID: <383768.rc1979640149@nixpkgs.nixlore.dev>
In-Reply-To: <383768.rc1966606569@nixpkgs.nixlore.dev>
References: <383768@nixpkgs.nixlore.dev> <383768.rc1966606569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383768#discussion_r1979640149
X-GitHub-Login: alex-spataru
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

@SuperSandro2000 @polygon Would it be helpful for future releases if I add a CMake flag specifically for the Nix build? I haven’t used Nix myself, but I’d love to make my project easier to maintain for package maintainers.
