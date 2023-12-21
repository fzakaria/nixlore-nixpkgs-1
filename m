From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu: add rutabaga-gfx-ffi support (aka wayland/vulkan forwarding)
Date: Thu, 21 Dec 2023 13:35:03 +0000
Message-ID: <275820.rc1434086239@nixpkgs.nixlore.dev>
In-Reply-To: <275820.patch.00caf7cc3104@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev> <275820.patch.00caf7cc3104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820#discussion_r1434086239
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix b/pkgs/by-name/ru/rutabaga-gfx-ffi/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "crosvm";
> +    rev = "46279a0c03f8892f22ebd8c0dc19e4a6dc8aac41";
> +    hash = "sha256-xHT3uWPGVqXFr5G08jliti5RXSsZLb6fH8eiy8cyzNY=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [
> +    ./0001-rutabaga_gfx-don-t-clone-wayland-memfd-file-descript.patch

Still want to let upstream review these patches.
