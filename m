From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Fri, 11 Apr 2025 17:59:19 +0000
Message-ID: <394969.c2797661969@nixpkgs.nixlore.dev>
In-Reply-To: <394969@nixpkgs.nixlore.dev>
References: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969#issuecomment-2797661969
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I have: 

```bash
[anadon@puttimon:~]$ ldd /nix/store/cjkp6s6rdxia1zzarfrjvcwqys6s8fs4-epson-inkjet-printer-escpr2-1.2.28/lib/cups/filter/epson-escpr-wrapper2
        linux-vdso.so.1 (0x00007ffd81936000)
        libpthread.so.0 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libpthread.so.0 (0x00007f32f477d000)
        libm.so.6 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libm.so.6 (0x00007f32f4696000)
        libcupsimage.so.2 => /nix/store/72mhzpjv11jhw3wwxyryi24f5gij6c7a-cups-2.4.11-lib/lib/libcupsimage.so.2 (0x00007f32f4691000)
        libcups.so.2 => /nix/store/72mhzpjv11jhw3wwxyryi24f5gij6c7a-cups-2.4.11-lib/lib/libcups.so.2 (0x00007f32f4604000)
        libc.so.6 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 (0x00007f32f440c000)
        /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007f32f4784000)
        libavahi-common.so.3 => /nix/store/gsgbshznzn284xrh2mc3qr6737ksy066-avahi-0.8/lib/libavahi-common.so.3 (0x00007f32f43fb000)
        libavahi-client.so.3 => /nix/store/gsgbshznzn284xrh2mc3qr6737ksy066-avahi-0.8/lib/libavahi-client.so.3 (0x00007f32f43e8000)
        libgnutls.so.30 => /nix/store/1md58p5vm4dixcwwpwrs78a7kjf6nnqk-gnutls-3.8.6/lib/libgnutls.so.30 (0x00007f32f4000000)
        libz.so.1 => /nix/store/vpg96mfr1jw5arlqg831i69g29v0sdb3-zlib-1.3.1/lib/libz.so.1 (0x00007f32f43ca000)
        libssp.so.0 => /nix/store/mhd0rk497xm0xnip7262xdw9bylvzh99-gcc-13.3.0-lib/lib/libssp.so.0 (0x00007f32f43c3000)
        libdbus-1.so.3 => /nix/store/x6d5hr4p2sfmj0fdqaid6rxgqa9k8als-dbus-1.14.10-lib/lib/libdbus-1.so.3 (0x00007f32f436a000)
        libdl.so.2 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libdl.so.2 (0x00007f32f4365000)
        libp11-kit.so.0 => /nix/store/smd33cbgm2pwwnwj9l4b4fk39bdxfsfv-p11-kit-0.25.5/lib/libp11-kit.so.0 (0x00007f32f3e60000)
        libidn2.so.0 => /nix/store/qwjjm4j652ck9izaid7bz63s4hd5bnha-libidn2-2.3.7/lib/libidn2.so.0 (0x00007f32f4332000)
        libunistring.so.5 => /nix/store/6pqgj71r0850b0cd95yxx0d52zax016i-libunistring-1.2/lib/libunistring.so.5 (0x00007f32f3ca8000)
        libtasn1.so.6 => /nix/store/wr7w1x0x1j4qli60wm22q3bc02dga08c-libtasn1-4.20.0/lib/libtasn1.so.6 (0x00007f32f431c000)
        libnettle.so.8 => /nix/store/q95qgxy40rx1ifa13j8l38sx3myvkhb9-nettle-3.10/lib/libnettle.so.8 (0x00007f32f42c7000)
        libhogweed.so.6 => /nix/store/q95qgxy40rx1ifa13j8l38sx3myvkhb9-nettle-3.10/lib/libhogweed.so.6 (0x00007f32f4279000)
        libgmp.so.10 => /nix/store/nn7nj7xq8gdfyxqhchphzia7i34rwb0v-gmp-with-cxx-6.3.0/lib/libgmp.so.10 (0x00007f32f3c03000)
        libsystemd.so.0 => /nix/store/s5bs6fbnh8w94klnr36dvbflxn7xjxia-systemd-minimal-256.10/lib/libsystemd.so.0 (0x00007f32f3aeb000)
        libffi.so.8 => /nix/store/wxgvd9mivxdbahxidq751gxyz7x7jb8n-libffi-3.4.6/lib/libffi.so.8 (0x00007f32f4268000)
        libcap.so.2 => /nix/store/fx6mfndjsbb0dqn9jzf1ksz9wf1dlrq7-libcap-2.70-lib/lib/libcap.so.2 (0x00007f32f425a000)
```
