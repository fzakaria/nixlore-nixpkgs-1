From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlx-overlay-s: add required libraries
Date: Wed, 21 Aug 2024 14:55:17 +0000
Message-ID: <335597.c2302259614@nixpkgs.nixlore.dev>
In-Reply-To: <335597@nixpkgs.nixlore.dev>
References: <335597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335597#issuecomment-2302259614
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, added libuuid.

```console
$ ldd ./result/bin/wlx-overlay-s | head
        linux-vdso.so.1 (0x00007fff9cbf4000)
        /nix/store/g6824gv9m60v6d5wk1s4ry39yih332nn-libxkbcommon-1.7.0/lib/libxkbcommon.so.0 (0x00007fd425b8d000)
        /nix/store/gvqs9hrmw50gi9ipww1vf5lh1qx904qi-wayland-1.23.0/lib/libwayland-client.so.0 (0x00007fd425b7a000)
        /nix/store/jmm70ras7i2ak9kvkxpy368a7vqx2hi8-vulkan-loader-1.3.283.0/lib/libvulkan.so.1 (0x00007fd423f83000)
        /nix/store/lgnf9wi3qr3rnrsw1n5rr89nlbph39mh-util-linux-minimal-2.39.4-lib/lib/libuuid.so.1 (0x00007fd425b6e000)
        /nix/store/lnqwj5a3rl82rp96kxzxqdhzvz98scwb-libglvnd-1.7.0/lib/libEGL.so.1 (0x00007fd423f6d000)
        /nix/store/lnqwj5a3rl82rp96kxzxqdhzvz98scwb-libglvnd-1.7.0/lib/libGL.so.1 (0x00007fd423edf000)
        libxcb.so.1 => /nix/store/s66a02hbra4cgzf51v0hpavf865hcic0-libxcb-1.17.0/lib/libxcb.so.1 (0x00007fd423eb3000)
        libasound.so.2 => /nix/store/dawm9mrlzm3b2vc30awfs19lbsiy96zq-alsa-lib-1.2.11/lib/libasound.so.2 (0x00007fd423d99000)
        libxkbcommon-x11.so.0 => /nix/store/g6824gv9m60v6d5wk1s4ry39yih332nn-libxkbcommon-1.7.0/lib/libxkbcommon-x11.so.0 (0x00007fd423d8e000)
```
