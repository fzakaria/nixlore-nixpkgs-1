From: "Amondale" <Amondale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Sun, 25 Jan 2026 18:15:03 +0000
Message-ID: <354513.c3797037797@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-3797037797
X-GitHub-Login: Amondale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically any AppImage is not worth the effort even trying to track down each .so needed and adding with nix-ld? I tried to get the ChessMD AppImage to run under nixos 25.11 but after onesy-twosy'ing shared libraries libdrm and freetype, the app still returns `ChessMD-x86_64.AppImage: error while loading shared libraries: libcom_err.so.2: cannot open shared object file: No such file or directory` and I can't find that shared library in any nix-pkgs. Help?
