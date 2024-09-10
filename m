From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switchres: init at 2.2.1
Date: Tue, 10 Sep 2024 16:05:33 +0000
Message-ID: <340709.c2341366850@nixpkgs.nixlore.dev>
In-Reply-To: <340709@nixpkgs.nixlore.dev>
References: <340709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340709#issuecomment-2341366850
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221 Not sure why it's complaining about X11. I'm booted up into KDE 6 with X11.

![image](https://github.com/user-attachments/assets/83071eb5-53c0-4877-9f7e-98889b2f7bb7)

But to does seem to building ok now. Here is the full build log:
```
[damian@nixos-desktop:~]$ nix-shell -p switchres -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/754161a10fc566e5f0c949b51c72b74beb386afd.zip
these 2 derivations will be built:
  /nix/store/4p2221ygz16n85m48kwkmjf8j62b79vj-source.drv
  /nix/store/2vpvj79fkrnrx5xcyvfs8dbghfcndfnd-switchres-2.2.1.drv
these 16 paths will be fetched (4.32 MiB download, 16.08 MiB unpacked):
  /nix/store/99paw0fafwm8qk4rwndyl7cvmsy77bp6-curl-8.9.1
  /nix/store/gg33ilcxhn7pfafk0nq69qqapj5l63nq-curl-8.9.1-bin
  /nix/store/187fk8nan75f417bsglb2qw22kgfa69x-curl-8.9.1-dev
  /nix/store/mmqdbx40m784rhf112wr26jxv6rp0d0f-curl-8.9.1-man
  /nix/store/kyjgw7mmwv553nq7gjgrdpjkc2sbbazb-krb5-1.21.3
  /nix/store/2n3j7i0k45h7w6r1k7x7qh330q6kwcqv-krb5-1.21.3-dev
  /nix/store/31alln8xhjq0nzawswnzmrh0w32bkcwr-krb5-1.21.3-lib
  /nix/store/lpz7x09f8cqzqwsgfg8sday6jvp0dcrp-libssh2-1.11.0
  /nix/store/3nfp6v7b39ahd9sjwjd349rj727068xx-libssh2-1.11.0-dev
  /nix/store/sblww37ig036rvrib2j5z9p2mydvw6ha-mirrors-list
  /nix/store/vlzdqwzxhc951ygla7l97674737gd7bg-nghttp2-1.62.1
  /nix/store/n22ib0szv7ckmgc7sv6341cpk08g73rj-nghttp2-1.62.1-dev
  /nix/store/ww0n18vi957ilwgj867x99dsjpqy9f5a-nghttp2-1.62.1-lib
  /nix/store/nsrxmqmlcppv9wkkxfaj841bjf5pnr1s-openssl-3.0.14
  /nix/store/ykd2a6gzbdx8a9awyj9n42kvcrqmyy79-openssl-3.0.14-bin
  /nix/store/ffi4lgb1q372dbxiir8ahci4p1vjibzy-openssl-3.0.14-dev
copying path '/nix/store/sblww37ig036rvrib2j5z9p2mydvw6ha-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/mmqdbx40m784rhf112wr26jxv6rp0d0f-curl-8.9.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/vlzdqwzxhc951ygla7l97674737gd7bg-nghttp2-1.62.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ww0n18vi957ilwgj867x99dsjpqy9f5a-nghttp2-1.62.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/nsrxmqmlcppv9wkkxfaj841bjf5pnr1s-openssl-3.0.14' from 'https://cache.nixos.org'...
copying path '/nix/store/n22ib0szv7ckmgc7sv6341cpk08g73rj-nghttp2-1.62.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/31alln8xhjq0nzawswnzmrh0w32bkcwr-krb5-1.21.3-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/lpz7x09f8cqzqwsgfg8sday6jvp0dcrp-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ykd2a6gzbdx8a9awyj9n42kvcrqmyy79-openssl-3.0.14-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ffi4lgb1q372dbxiir8ahci4p1vjibzy-openssl-3.0.14-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/99paw0fafwm8qk4rwndyl7cvmsy77bp6-curl-8.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kyjgw7mmwv553nq7gjgrdpjkc2sbbazb-krb5-1.21.3' from 'https://cache.nixos.org'...
copying path '/nix/store/3nfp6v7b39ahd9sjwjd349rj727068xx-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/gg33ilcxhn7pfafk0nq69qqapj5l63nq-curl-8.9.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/2n3j7i0k45h7w6r1k7x7qh330q6kwcqv-krb5-1.21.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/187fk8nan75f417bsglb2qw22kgfa69x-curl-8.9.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/4p2221ygz16n85m48kwkmjf8j62b79vj-source.drv'...

trying https://github.com/antonioginer/switchres/archive/refs/tags/v2.2.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  126k    0  126k    0     0   221k      0 --:--:-- --:--:-- --:--:--  221k
unpacking source archive /build/v2.2.1.tar.gz
building '/nix/store/2vpvj79fkrnrx5xcyvfs8dbghfcndfnd-switchres-2.2.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/a6lla2p39p579d0j62nn8q6s6hffkacg-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/vpvy79k1qq02p1vyqjk6nb89gwhxqvyb-bash-5.2p32/bin/bash
grep: warning: stray \ before #
Switchres 2.2.1
X support enabled
KMS support enabled
SDL2 support enabled
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC monitor.cpp -o monitor.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC modeline.cpp -o modeline.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC switchres.cpp -o switchres.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC display.cpp -o display.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC custom_video.cpp -o custom_video.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC log.cpp -o log.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC switchres_wrapper.cpp -o switchres_wrapper.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC edid.cpp -o edid.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC display_linux.cpp -o display_linux.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC custom_video_xrandr.cpp -o custom_video_xrandr.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC custom_video_drmkms.cpp -o custom_video_drmkms.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC display_sdl2.cpp -o display_sdl2.o
g++ -shared -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC -Wl,-soname,libswitchres.so.2 -o libswitchres.so.2.2.1 monitor.o modeline.o switchres.o display.o custom_video.o log.o switchres_wrapper.o edid.o display_linux.o custom_video_xrandr.o custom_video_drmkms.o display_sdl2.o
g++ -c -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC -DSR_WIN32_STATIC switchres_wrapper.cpp -o switchres_wrapper.o
ar rcs libswitchres.a monitor.o modeline.o switchres.o display.o custom_video.o log.o switchres_wrapper.o edid.o display_linux.o custom_video_xrandr.o custom_video_drmkms.o display_sdl2.o

g++ -O3 -Wall -Wextra -DSR_WITH_XRANDR -DSR_WITH_KMSDRM -DSR_WITH_SDL2  -D_REENTRANT -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include -I/nix/store/kxqcbxk6ha8smyyhp3a0k7xgyi4365s4-libdrm-2.4.122-dev/include/libdrm -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include -I/nix/store/v3mykjwcyg50kgdr0f5gpa0hzhk1k687-SDL2-2.30.6-dev/include/SDL2 -fPIC  monitor.o modeline.o switchres.o display.o custom_video.o log.o switchres_wrapper.o edid.o display_linux.o custom_video_xrandr.o custom_video_drmkms.o display_sdl2.o switchres_main.cpp -L/nix/store/n2aif1mg86whm5ls99w33558whkyh4za-libdrm-2.4.122/lib -L/nix/store/m1d9yhb7wbanfgyzfbd1i3n3fvk3l8z7-SDL2-2.30.6/lib -ldrm -Wl,-rpath,/nix/store/m1d9yhb7wbanfgyzfbd1i3n3fvk3l8z7-SDL2-2.30.6/lib -Wl,--enable-new-dtags -lSDL2 -ldl -o switchres
Running phase: installPhase
install flags: SHELL=/nix/store/vpvy79k1qq02p1vyqjk6nb89gwhxqvyb-bash-5.2p32/bin/bash install
grep: warning: stray \ before #
Switchres 2.2.1
X support enabled
KMS support enabled
SDL2 support enabled
install -Dm644 libswitchres.so.2.2.1 /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/lib/libswitchres.so.2.2.1
install -Dm644 switchres_defines.h /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/include/switchres/switchres_defines.h
install -Dm644 switchres_wrapper.h /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/include/switchres/switchres_wrapper.h
install -Dm644 switchres.h /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/include/switchres/switchres.h
install -Dm644 switchres.pc /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/lib/pkgconfig/switchres.pc
ln -s -f libswitchres.so.2.2.1 /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/lib/libswitchres.so.2
ln -s -f libswitchres.so.2 /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/lib/libswitchres.so
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1
shrinking /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/bin/switchres
shrinking /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/lib/libswitchres.so.2.2.1
checking for references to /build/ in /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1...
patching script interpreter paths in /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1
stripping (with command strip and flags -S -p) in  /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/lib /nix/store/m59ym7qqcsvzb088dzyx2q4385g8wfpi-switchres-2.2.1/bin
```

Could it be with how I'm running it? Sorry I'm fairly new to NixOS so still figuring some of these things out 😅
