From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update mpv propagatedBuildInputs
Date: Mon, 05 Aug 2024 19:17:59 +0000
Message-ID: <311268.c2269745799@nixpkgs.nixlore.dev>
In-Reply-To: <311268@nixpkgs.nixlore.dev>
References: <311268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311268#issuecomment-2269745799
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes don't appear to be correct, and the errors can be ignored:
```pc
cat /nix/store/2h3mmcp67fwkcg09ckyn0mqwx6cdqwxh-mpv-0.38.0-dev/lib/pkgconfig/mpv.pc
prefix=/nix/store/9xvhp8a7512yypshn7gjcwxnip5iam18-mpv-0.38.0
includedir=/nix/store/2h3mmcp67fwkcg09ckyn0mqwx6cdqwxh-mpv-0.38.0-dev/include
libdir=${prefix}/lib

Name: mpv
Description: mpv media player client library
Version: 2.3.0
Requires.private: wayland-client >=  1.20.0, libass >=  0.12.2, libavcodec >=  58.134.100, libavfilter >=  7.110.100, libavformat >=  58.76.100, libavutil >=  56.70.100, libplacebo >= 6.338.2, libswresample >=  3.9.100, libswscale >=  5.9.100, dvdnav >=  4.2.0, dvdread >=  4.1.0, mujs >=  1.0.0, lcms2 >=  2.6, libarchive >=  3.4.0, libavdevice >=  58.13.100, libbluray >=  0.3.0, lua < 5.3.0, lua >= 5.1.0, rubberband >=  1.8.0, sdl2, uchardet, zimg >=  2.9, zlib, alsa >=  1.0.18, openal >=  1.13, libpipewire-0.3 >=  0.3.48, libpulse >=  1.0, caca >=  0.99.beta18, libdrm >=  2.4.105, gbm >=  17.1.0, libjpeg, wayland-cursor >=  1.20.0, wayland-protocols >=  1.25, xkbcommon >=  0.3.0, x11 >=  1.0.0, xscrnsaver >=  1.0.0, xext >=  1.0.0, xpresent >=  1.0.0, xrandr >=  1.4.0, xv, egl >=  1.4.0, wayland-egl >=  9.0.0, vulkan >=  1.1.70, ffnvcodec >=  11.1.5.1, libva-drm >=  1.1.0, libva-wayland >=  1.1.0, libva-x11 >=  1.1.0, libva >=  1.1.0, vdpau >=  0.2
Libs: -L${libdir} -lmpv
Libs.private: -latomic -pthread -lm -lrt
Cflags: -I${includedir}
```
