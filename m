From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Tue, 05 Mar 2024 11:46:36 +0000
Message-ID: <293312.rc1512688117@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#discussion_r1512688117
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
> @@ -317,27 +317,6 @@ in
> [...]
> -    # FIXME: build fail with GCC13:
> -    # error: 'mic_device_name' has incomplete type
> -    stdenv = gcc12Stdenv;
> -    meta = {
> -      description = "Port of Citra to libretro";
> -      license = lib.licenses.gpl2Plus;
> -    };
> -  };

As I said before, https://github.com/libretro/citra still exists so I don't see a reason for removal.
