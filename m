From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gpick
Date: Tue, 07 Jan 2025 15:23:59 +0000
Message-ID: <371830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *gpick*

## Build log

Build Log
```bash
this derivation will be built:
  /nix/store/gz4b05jlxc4xjf9c51gv5vdwk5x57vpb-gpick-0.3.drv
building '/nix/store/gz4b05jlxc4xjf9c51gv5vdwk5x57vpb-gpick-0.3.drv'...
_addToLuaPath called for dir /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5
_addToLuaPath called for dir /nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2
_addToLuaPath called for dir /nix/store/0nmsi40rfxgv5r2c7673c9lv42rxvpb3-wrap-gapps-hook
newpath: /nix/store/ba8g7jzqh1ispk24ml5qlr7m9zvjw0bg-make-binary-wrapper-hook
_addToLuaPath called for dir /nix/store/ba8g7jzqh1ispk24ml5qlr7m9zvjw0bg-make-binary-wrapper-hook
newpath: /nix/store/qj9sknibkcml9b4v8gwljh4ph3yg9ssb-die-hook
_addToLuaPath called for dir /nix/store/qj9sknibkcml9b4v8gwljh4ph3yg9ssb-die-hook
newpath: /nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev
_addToLuaPath called for dir /nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev
newpath: /nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev
_addToLuaPath called for dir /nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev
newpath: /nix/store/921p7wm9zhml92jdr1mqplfqsgjdxpqq-dbus-1.14.10-dev
_addToLuaPath called for dir /nix/store/921p7wm9zhml92jdr1mqplfqsgjdxpqq-dbus-1.14.10-dev
newpath: /nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev
_addToLuaPath called for dir /nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev
newpath: /nix/store/5ayb629gzbkc3amm6zd5jp1aciprb2zs-expat-2.6.4
_addToLuaPath called for dir /nix/store/5ayb629gzbkc3amm6zd5jp1aciprb2zs-expat-2.6.4
newpath: /nix/store/yilji2wsh4v7vlfayywxac36blq5jld4-dbus-1.14.10-lib
_addToLuaPath called for dir /nix/store/yilji2wsh4v7vlfayywxac36blq5jld4-dbus-1.14.10-lib
newpath: /nix/store/fizhmjga78lvd077wrf6zpi3jn36ml9v-dbus-1.14.10
_addToLuaPath called for dir /nix/store/fizhmjga78lvd077wrf6zpi3jn36ml9v-dbus-1.14.10
newpath: /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
_addToLuaPath called for dir /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
newpath: /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
_addToLuaPath called for dir /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
newpath: /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1
_addToLuaPath called for dir /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1
newpath: /nix/store/w661s7ai2rbh411r3w94fbfp802xnz8y-libffi-3.4.6-dev
_addToLuaPath called for dir /nix/store/w661s7ai2rbh411r3w94fbfp802xnz8y-libffi-3.4.6-dev
newpath: /nix/store/r04wysx6yl7ys1rdv1b1lih6in1810r0-libffi-3.4.6
_addToLuaPath called for dir /nix/store/r04wysx6yl7ys1rdv1b1lih6in1810r0-libffi-3.4.6
newpath: /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5
_addToLuaPath called for dir /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5
newpath: /nix/store/ym52wgq3kyp6c3sy27qnzd4g81i4d5v6-glibc-iconv-2.40
_addToLuaPath called for dir /nix/store/ym52wgq3kyp6c3sy27qnzd4g81i4d5v6-glibc-iconv-2.40
newpath: /nix/store/cyyixzc8vksa3snrhrfjd7292v010g3w-glib-2.82.1-bin
_addToLuaPath called for dir /nix/store/cyyixzc8vksa3snrhrfjd7292v010g3w-glib-2.82.1-bin
newpath: /nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1
_addToLuaPath called for dir /nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1
newpath: /nix/store/snk2ra4xgdb4pjf451yka2khwhxnrl62-at-spi2-core-2.54.0
_addToLuaPath called for dir /nix/store/snk2ra4xgdb4pjf451yka2khwhxnrl62-at-spi2-core-2.54.0
newpath: /nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev
_addToLuaPath called for dir /nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev
/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev already parsed
newpath: /nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev
_addToLuaPath called for dir /nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev
newpath: /nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev
_addToLuaPath called for dir /nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev
newpath: /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
_addToLuaPath called for dir /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
newpath: /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
_addToLuaPath called for dir /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
/nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev already parsed
newpath: /nix/store/8b6a13p92vfxl4v4wjjj2aznknzac35z-bzip2-1.0.8-dev
_addToLuaPath called for dir /nix/store/8b6a13p92vfxl4v4wjjj2aznknzac35z-bzip2-1.0.8-dev
newpath: /nix/store/mglixp03lsp0w986svwdvm7vcy17rdax-bzip2-1.0.8-bin
_addToLuaPath called for dir /nix/store/mglixp03lsp0w986svwdvm7vcy17rdax-bzip2-1.0.8-bin
newpath: /nix/store/ivl2v8rgg7qh1jkj5pwpqycax3rc2hnl-bzip2-1.0.8
_addToLuaPath called for dir /nix/store/ivl2v8rgg7qh1jkj5pwpqycax3rc2hnl-bzip2-1.0.8
newpath: /nix/store/kp75hjgjw7mas6irhf4dqpdlkhqhzix4-brotli-1.1.0-dev
_addToLuaPath called for dir /nix/store/kp75hjgjw7mas6irhf4dqpdlkhqhzix4-brotli-1.1.0-dev
newpath: /nix/store/8zvalh0pmrmzypynv2gh8mw1vkkys19i-brotli-1.1.0-lib
_addToLuaPath called for dir /nix/store/8zvalh0pmrmzypynv2gh8mw1vkkys19i-brotli-1.1.0-lib
newpath: /nix/store/kcd3nbf8iklwi5djyjyqg4k55cgf0xbp-brotli-1.1.0
_addToLuaPath called for dir /nix/store/kcd3nbf8iklwi5djyjyqg4k55cgf0xbp-brotli-1.1.0
newpath: /nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev
_addToLuaPath called for dir /nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev
newpath: /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
_addToLuaPath called for dir /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
/nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev already parsed
newpath: /nix/store/ayk2mh02j7wrvgx17155xcwvpmgrzzka-libpng-apng-1.6.43
_addToLuaPath called for dir /nix/store/ayk2mh02j7wrvgx17155xcwvpmgrzzka-libpng-apng-1.6.43
newpath: /nix/store/6h3h8437bqlcc54awn05jpswgps35j5r-freetype-2.13.3
_addToLuaPath called for dir /nix/store/6h3h8437bqlcc54awn05jpswgps35j5r-freetype-2.13.3
newpath: /nix/store/16fy9662jywzflidzljg08443zfkgq8v-fontconfig-2.15.0-bin
_addToLuaPath called for dir /nix/store/16fy9662jywzflidzljg08443zfkgq8v-fontconfig-2.15.0-bin
newpath: /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib
_addToLuaPath called for dir /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib
newpath: /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
_addToLuaPath called for dir /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev already parsed
newpath: /nix/store/5z7yxa99nghyvjrqspzlimgfsydc2an7-pixman-0.44.2
_addToLuaPath called for dir /nix/store/5z7yxa99nghyvjrqspzlimgfsydc2an7-pixman-0.44.2
newpath: /nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev
_addToLuaPath called for dir /nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev
/nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev already parsed
newpath: /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
_addToLuaPath called for dir /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
/nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev already parsed
newpath: /nix/store/hydpb5y96v36460hwj66xckxp64qdwcd-libXext-1.3.6-dev
_addToLuaPath called for dir /nix/store/hydpb5y96v36460hwj66xckxp64qdwcd-libXext-1.3.6-dev
newpath: /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
_addToLuaPath called for dir /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
newpath: /nix/store/s0q07j6sqwif67pq2yjazqgc74mwyi54-libXau-1.0.11-dev
_addToLuaPath called for dir /nix/store/s0q07j6sqwif67pq2yjazqgc74mwyi54-libXau-1.0.11-dev
newpath: /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
_addToLuaPath called for dir /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1 already parsed
newpath: /nix/store/hjbxiwsc587b8dc6v6pisa34aj10hq23-libXau-1.0.11
_addToLuaPath called for dir /nix/store/hjbxiwsc587b8dc6v6pisa34aj10hq23-libXau-1.0.11
newpath: /nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6
_addToLuaPath called for dir /nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6
newpath: /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
_addToLuaPath called for dir /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
newpath: /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
_addToLuaPath called for dir /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1 already parsed
newpath: /nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev
_addToLuaPath called for dir /nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev
newpath: /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
_addToLuaPath called for dir /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1 already parsed
newpath: /nix/store/dip0xkz4xdlvxc3r70hkv5x8780pq0gr-libxcb-1.17.0-dev
_addToLuaPath called for dir /nix/store/dip0xkz4xdlvxc3r70hkv5x8780pq0gr-libxcb-1.17.0-dev
newpath: /nix/store/2j3c18398phz5c1376x2qvva8gx9g551-libxcb-1.17.0
_addToLuaPath called for dir /nix/store/2j3c18398phz5c1376x2qvva8gx9g551-libxcb-1.17.0
newpath: /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10
_addToLuaPath called for dir /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10
newpath: /nix/store/l995bym22hcz8j97758pl0rdpczd7r7c-libXrender-0.9.11
_addToLuaPath called for dir /nix/store/l995bym22hcz8j97758pl0rdpczd7r7c-libXrender-0.9.11
newpath: /nix/store/dip0xkz4xdlvxc3r70hkv5x8780pq0gr-libxcb-1.17.0-dev
_addToLuaPath called for dir /nix/store/dip0xkz4xdlvxc3r70hkv5x8780pq0gr-libxcb-1.17.0-dev
/nix/store/dip0xkz4xdlvxc3r70hkv5x8780pq0gr-libxcb-1.17.0-dev already parsed
newpath: /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
_addToLuaPath called for dir /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev already parsed
newpath: /nix/store/gabcx8gnanf8pnb8qld978nq35qa50bq-cairo-1.18.2
_addToLuaPath called for dir /nix/store/gabcx8gnanf8pnb8qld978nq35qa50bq-cairo-1.18.2
newpath: /nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev
_addToLuaPath called for dir /nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev
/nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev already parsed
newpath: /nix/store/l4z6pipsj52civvrcy8sypy3cyjhin2c-fribidi-1.0.16-dev
_addToLuaPath called for dir /nix/store/l4z6pipsj52civvrcy8sypy3cyjhin2c-fribidi-1.0.16-dev
newpath: /nix/store/7mj44s84k3d3wy2rc6bz10y1135f9ips-fribidi-1.0.16
_addToLuaPath called for dir /nix/store/7mj44s84k3d3wy2rc6bz10y1135f9ips-fribidi-1.0.16
newpath: /nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev
_addToLuaPath called for dir /nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev
newpath: /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
_addToLuaPath called for dir /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev already parsed
newpath: /nix/store/yv9s42q6q88s75arhbqp6i7ixcyb7rpn-libtiff-4.7.0-dev
_addToLuaPath called for dir /nix/store/yv9s42q6q88s75arhbqp6i7ixcyb7rpn-libtiff-4.7.0-dev
newpath: /nix/store/03vb8v0mmr98b2rh11klsyd5xhmk0wd2-libdeflate-1.22
_addToLuaPath called for dir /nix/store/03vb8v0mmr98b2rh11klsyd5xhmk0wd2-libdeflate-1.22
newpath: /nix/store/6sxnhzr0i1r6bysqm4p9smvq4gjj2s60-libjpeg-turbo-3.0.4-dev
_addToLuaPath called for dir /nix/store/6sxnhzr0i1r6bysqm4p9smvq4gjj2s60-libjpeg-turbo-3.0.4-dev
newpath: /nix/store/v4kqr0bx2d6acb2bxmj4ck71mxjy9i10-libjpeg-turbo-3.0.4-bin
_addToLuaPath called for dir /nix/store/v4kqr0bx2d6acb2bxmj4ck71mxjy9i10-libjpeg-turbo-3.0.4-bin
newpath: /nix/store/jiiih03zpspc2lgcihz79yq0gd28zqqv-libjpeg-turbo-3.0.4
_addToLuaPath called for dir /nix/store/jiiih03zpspc2lgcihz79yq0gd28zqqv-libjpeg-turbo-3.0.4
newpath: /nix/store/mmah8dm69x4rj9zhpf0nawrlr6wwnmpp-libwebp-1.4.0
_addToLuaPath called for dir /nix/store/mmah8dm69x4rj9zhpf0nawrlr6wwnmpp-libwebp-1.4.0
newpath: /nix/store/26153nk3n2qm4ql1dkldzxcyb46r11as-xz-5.6.3-dev
_addToLuaPath called for dir /nix/store/26153nk3n2qm4ql1dkldzxcyb46r11as-xz-5.6.3-dev
newpath: /nix/store/h18s640fnhhj2qdh5vivcfbxvz377srg-xz-5.6.3-bin
_addToLuaPath called for dir /nix/store/h18s640fnhhj2qdh5vivcfbxvz377srg-xz-5.6.3-bin
newpath: /nix/store/c2njy6bv84kw1i4bjf5k5gn7gz8hn57n-xz-5.6.3
_addToLuaPath called for dir /nix/store/c2njy6bv84kw1i4bjf5k5gn7gz8hn57n-xz-5.6.3
newpath: /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
_addToLuaPath called for dir /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
/nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev already parsed
newpath: /nix/store/v4wsjzlrhzxra6dlzzwcpd6br55z10fd-zstd-1.5.6-dev
_addToLuaPath called for dir /nix/store/v4wsjzlrhzxra6dlzzwcpd6br55z10fd-zstd-1.5.6-dev
newpath: /nix/store/gxn6if7mzv1fqq2hlsl9nfqvx5ahszg7-zstd-1.5.6-bin
_addToLuaPath called for dir /nix/store/gxn6if7mzv1fqq2hlsl9nfqvx5ahszg7-zstd-1.5.6-bin
newpath: /nix/store/s0zynhz13rhg0gg8cy0ga4c0lnv3yqdn-zstd-1.5.6
_addToLuaPath called for dir /nix/store/s0zynhz13rhg0gg8cy0ga4c0lnv3yqdn-zstd-1.5.6
newpath: /nix/store/sf8b71w6f9r0fb3ya6ymnn7gpxdrjfzw-libtiff-4.7.0-bin
_addToLuaPath called for dir /nix/store/sf8b71w6f9r0fb3ya6ymnn7gpxdrjfzw-libtiff-4.7.0-bin
newpath: /nix/store/bq3k3dc1zmb4apnsz8l8z4lwlb8kh2lf-libtiff-4.7.0
_addToLuaPath called for dir /nix/store/bq3k3dc1zmb4apnsz8l8z4lwlb8kh2lf-libtiff-4.7.0
newpath: /nix/store/6sxnhzr0i1r6bysqm4p9smvq4gjj2s60-libjpeg-turbo-3.0.4-dev
_addToLuaPath called for dir /nix/store/6sxnhzr0i1r6bysqm4p9smvq4gjj2s60-libjpeg-turbo-3.0.4-dev
/nix/store/6sxnhzr0i1r6bysqm4p9smvq4gjj2s60-libjpeg-turbo-3.0.4-dev already parsed
newpath: /nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev
_addToLuaPath called for dir /nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev
/nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev already parsed
newpath: /nix/store/zfk34qfn5ps4skkzs1ijlbdfsg7cd4xm-gdk-pixbuf-2.42.12
_addToLuaPath called for dir /nix/store/zfk34qfn5ps4skkzs1ijlbdfsg7cd4xm-gdk-pixbuf-2.42.12
newpath: /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
_addToLuaPath called for dir /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev already parsed
newpath: /nix/store/l8x0x87qb2y5j71ff42nbnsqd6jpgdz8-gsettings-desktop-schemas-47.1
_addToLuaPath called for dir /nix/store/l8x0x87qb2y5j71ff42nbnsqd6jpgdz8-gsettings-desktop-schemas-47.1
newpath: /nix/store/5wcapmkm5xpm08qca6cfry8zv8wynw59-libICE-1.1.1-dev
_addToLuaPath called for dir /nix/store/5wcapmkm5xpm08qca6cfry8zv8wynw59-libICE-1.1.1-dev
newpath: /nix/store/yvj2adfbgx75k7lpfy1wcpsqlyawcimx-libICE-1.1.1
_addToLuaPath called for dir /nix/store/yvj2adfbgx75k7lpfy1wcpsqlyawcimx-libICE-1.1.1
newpath: /nix/store/h1va4kl3wl9i269z128w1j3la85052xm-libSM-1.2.4-dev
_addToLuaPath called for dir /nix/store/h1va4kl3wl9i269z128w1j3la85052xm-libSM-1.2.4-dev
newpath: /nix/store/5wcapmkm5xpm08qca6cfry8zv8wynw59-libICE-1.1.1-dev
_addToLuaPath called for dir /nix/store/5wcapmkm5xpm08qca6cfry8zv8wynw59-libICE-1.1.1-dev
/nix/store/5wcapmkm5xpm08qca6cfry8zv8wynw59-libICE-1.1.1-dev already parsed
newpath: /nix/store/7b7812zb655pjc9pn6836dg3894hkrli-libSM-1.2.4
_addToLuaPath called for dir /nix/store/7b7812zb655pjc9pn6836dg3894hkrli-libSM-1.2.4
newpath: /nix/store/h54g39nsqb3niqvaqswfqmb66xmsafzk-libXcomposite-0.4.6-dev
_addToLuaPath called for dir /nix/store/h54g39nsqb3niqvaqswfqmb66xmsafzk-libXcomposite-0.4.6-dev
newpath: /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
_addToLuaPath called for dir /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
newpath: /nix/store/ccxvdxia24ahl9digx34c0hi7458clny-libXfixes-6.0.1
_addToLuaPath called for dir /nix/store/ccxvdxia24ahl9digx34c0hi7458clny-libXfixes-6.0.1
newpath: /nix/store/dmrsv3wmp6d5yj809rq9m71sc7f4vf7p-libXcomposite-0.4.6
_addToLuaPath called for dir /nix/store/dmrsv3wmp6d5yj809rq9m71sc7f4vf7p-libXcomposite-0.4.6
newpath: /nix/store/85izidl79nzjfww2qmirr56bf6d4rvqq-libXcursor-1.2.3-dev
_addToLuaPath called for dir /nix/store/85izidl79nzjfww2qmirr56bf6d4rvqq-libXcursor-1.2.3-dev
newpath: /nix/store/7pp9bjg41wjh83fpqjgv7lc4jmp8ymfk-libXcursor-1.2.3
_addToLuaPath called for dir /nix/store/7pp9bjg41wjh83fpqjgv7lc4jmp8ymfk-libXcursor-1.2.3
newpath: /nix/store/ks4zgc18478bizwsia1kng3b4k9pm1yw-libXdamage-1.1.6-dev
_addToLuaPath called for dir /nix/store/ks4zgc18478bizwsia1kng3b4k9pm1yw-libXdamage-1.1.6-dev
newpath: /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
_addToLuaPath called for dir /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
/nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev already parsed
newpath: /nix/store/fqdqqdgzx5nspa41dg58rb2949wvmk88-libXdamage-1.1.6
_addToLuaPath called for dir /nix/store/fqdqqdgzx5nspa41dg58rb2949wvmk88-libXdamage-1.1.6
newpath: /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
_addToLuaPath called for dir /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
/nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev already parsed
newpath: /nix/store/rk7hla6dk2iry0p0jn41rvj93k79a308-libXi-1.8.2-dev
_addToLuaPath called for dir /nix/store/rk7hla6dk2iry0p0jn41rvj93k79a308-libXi-1.8.2-dev
newpath: /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
_addToLuaPath called for dir /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
/nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev already parsed
newpath: /nix/store/hydpb5y96v36460hwj66xckxp64qdwcd-libXext-1.3.6-dev
_addToLuaPath called for dir /nix/store/hydpb5y96v36460hwj66xckxp64qdwcd-libXext-1.3.6-dev
/nix/store/hydpb5y96v36460hwj66xckxp64qdwcd-libXext-1.3.6-dev already parsed
newpath: /nix/store/6h09wqqg2y4gnjlcq48qkxdsgdhgfnjh-libXi-1.8.2
_addToLuaPath called for dir /nix/store/6h09wqqg2y4gnjlcq48qkxdsgdhgfnjh-libXi-1.8.2
newpath: /nix/store/ib9zkr8ljl73nva9nhnlvg91yp9kn1mz-libXrandr-1.5.4-dev
_addToLuaPath called for dir /nix/store/ib9zkr8ljl73nva9nhnlvg91yp9kn1mz-libXrandr-1.5.4-dev
newpath: /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
_addToLuaPath called for dir /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
/nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev already parsed
newpath: /nix/store/d9mc7nmn41adr2y45i8rncycg2ih96jd-libXrandr-1.5.4
_addToLuaPath called for dir /nix/store/d9mc7nmn41adr2y45i8rncycg2ih96jd-libXrandr-1.5.4
newpath: /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
_addToLuaPath called for dir /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
/nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev already parsed
newpath: /nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev
_addToLuaPath called for dir /nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev
newpath: /nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev
_addToLuaPath called for dir /nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev
/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev already parsed
newpath: /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
_addToLuaPath called for dir /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev already parsed
newpath: /nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev
_addToLuaPath called for dir /nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev
newpath: /nix/store/7ikw1adxlhvgx7gr79lgsza11j4nj12n-graphite2-1.3.14-dev
_addToLuaPath called for dir /nix/store/7ikw1adxlhvgx7gr79lgsza11j4nj12n-graphite2-1.3.14-dev
newpath: /nix/store/gfg5gjsvri5zf4b7lx3vjnrmni9ahb0g-graphite2-1.3.14
_addToLuaPath called for dir /nix/store/gfg5gjsvri5zf4b7lx3vjnrmni9ahb0g-graphite2-1.3.14
newpath: /nix/store/p3g167rbg9zysllq7g1r44y5pz8r4k5r-harfbuzz-10.1.0
_addToLuaPath called for dir /nix/store/p3g167rbg9zysllq7g1r44y5pz8r4k5r-harfbuzz-10.1.0
newpath: /nix/store/s870yfwqbx8ddnkh1ak40p5an906g7ck-libXft-2.3.8-dev
_addToLuaPath called for dir /nix/store/s870yfwqbx8ddnkh1ak40p5an906g7ck-libXft-2.3.8-dev
newpath: /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
_addToLuaPath called for dir /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
/nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev already parsed
newpath: /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
_addToLuaPath called for dir /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev already parsed
newpath: /nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev
_addToLuaPath called for dir /nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev
/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev already parsed
newpath: /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
_addToLuaPath called for dir /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev already parsed
newpath: /nix/store/yf0rrjirmz7kkcmw76af246y0m303dph-libXft-2.3.8
_addToLuaPath called for dir /nix/store/yf0rrjirmz7kkcmw76af246y0m303dph-libXft-2.3.8
newpath: /nix/store/cff40gnjk686dysa01dhv15bpb9wjf8c-pango-1.54.0-bin
_addToLuaPath called for dir /nix/store/cff40gnjk686dysa01dhv15bpb9wjf8c-pango-1.54.0-bin
newpath: /nix/store/g09ks6j7h74m55nsr7v9i1m37j25r23b-pango-1.54.0
_addToLuaPath called for dir /nix/store/g09ks6j7h74m55nsr7v9i1m37j25r23b-pango-1.54.0
newpath: /nix/store/wjpikbgivasi62j96csmdf5w00kkwnf9-libglvnd-1.7.0-dev
_addToLuaPath called for dir /nix/store/wjpikbgivasi62j96csmdf5w00kkwnf9-libglvnd-1.7.0-dev
newpath: /nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0
_addToLuaPath called for dir /nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0
newpath: /nix/store/yan7xnjlp3l7pg82qz46b7z7x9za4flf-wayland-1.23.1-dev
_addToLuaPath called for dir /nix/store/yan7xnjlp3l7pg82qz46b7z7x9za4flf-wayland-1.23.1-dev
newpath: /nix/store/4vmlxm1pqgphcq6326ff5cz8ycawaagc-wayland-1.23.1
_addToLuaPath called for dir /nix/store/4vmlxm1pqgphcq6326ff5cz8ycawaagc-wayland-1.23.1
newpath: /nix/store/6qkg40r0qb6z0n9rhkyzlibclpi5wbfj-wayland-protocols-1.38
_addToLuaPath called for dir /nix/store/6qkg40r0qb6z0n9rhkyzlibclpi5wbfj-wayland-protocols-1.38
newpath: /nix/store/as1ryjnni86yl0bmn6bm5yji2lxaxgba-libXinerama-1.1.5-dev
_addToLuaPath called for dir /nix/store/as1ryjnni86yl0bmn6bm5yji2lxaxgba-libXinerama-1.1.5-dev
newpath: /nix/store/b5sm62yj9yxihcn5d1vp6vsrymqfja5i-libXinerama-1.1.5
_addToLuaPath called for dir /nix/store/b5sm62yj9yxihcn5d1vp6vsrymqfja5i-libXinerama-1.1.5
newpath: /nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev
_addToLuaPath called for dir /nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev
newpath: /nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev
_addToLuaPath called for dir /nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev
newpath: /nix/store/ghb61mqc90qf1nx6kyahhhagicyxvcyg-gmp-with-cxx-6.3.0
_addToLuaPath called for dir /nix/store/ghb61mqc90qf1nx6kyahhhagicyxvcyg-gmp-with-cxx-6.3.0
newpath: /nix/store/v8cr3bn9xj7zbri4v8y77qk7r6zlszkl-cups-2.4.11-lib
_addToLuaPath called for dir /nix/store/v8cr3bn9xj7zbri4v8y77qk7r6zlszkl-cups-2.4.11-lib
newpath: /nix/store/26fb46gwc5sbd045nj3dxw4zqpml359i-cups-2.4.11
_addToLuaPath called for dir /nix/store/26fb46gwc5sbd045nj3dxw4zqpml359i-cups-2.4.11
newpath: /nix/store/0whdwl2a2jcykffs7p60h32khzlp2ksd-gtk+3-3.24.43
_addToLuaPath called for dir /nix/store/0whdwl2a2jcykffs7p60h32khzlp2ksd-gtk+3-3.24.43
newpath: /nix/store/ymwk6q3ac91r731bv5z84bcw84l4m48m-librsvg-2.58.3-dev
_addToLuaPath called for dir /nix/store/ymwk6q3ac91r731bv5z84bcw84l4m48m-librsvg-2.58.3-dev
newpath: /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
_addToLuaPath called for dir /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev already parsed
newpath: /nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev
_addToLuaPath called for dir /nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev
/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev already parsed
newpath: /nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev
_addToLuaPath called for dir /nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev
/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev already parsed
newpath: /nix/store/jqqqz068sps7lvf8skn34l2j7ajcybjk-librsvg-2.58.3
_addToLuaPath called for dir /nix/store/jqqqz068sps7lvf8skn34l2j7ajcybjk-librsvg-2.58.3
_addToLuaPath called for dir /nix/store/ba8g7jzqh1ispk24ml5qlr7m9zvjw0bg-make-binary-wrapper-hook
/nix/store/ba8g7jzqh1ispk24ml5qlr7m9zvjw0bg-make-binary-wrapper-hook already parsed
_addToLuaPath called for dir /nix/store/qj9sknibkcml9b4v8gwljh4ph3yg9ssb-die-hook
/nix/store/qj9sknibkcml9b4v8gwljh4ph3yg9ssb-die-hook already parsed
_addToLuaPath called for dir /nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev
/nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev already parsed
_addToLuaPath called for dir /nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev
/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev already parsed
_addToLuaPath called for dir /nix/store/921p7wm9zhml92jdr1mqplfqsgjdxpqq-dbus-1.14.10-dev
/nix/store/921p7wm9zhml92jdr1mqplfqsgjdxpqq-dbus-1.14.10-dev already parsed
_addToLuaPath called for dir /nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev
/nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev already parsed
_addToLuaPath called for dir /nix/store/5ayb629gzbkc3amm6zd5jp1aciprb2zs-expat-2.6.4
/nix/store/5ayb629gzbkc3amm6zd5jp1aciprb2zs-expat-2.6.4 already parsed
_addToLuaPath called for dir /nix/store/yilji2wsh4v7vlfayywxac36blq5jld4-dbus-1.14.10-lib
/nix/store/yilji2wsh4v7vlfayywxac36blq5jld4-dbus-1.14.10-lib already parsed
_addToLuaPath called for dir /nix/store/fizhmjga78lvd077wrf6zpi3jn36ml9v-dbus-1.14.10
/nix/store/fizhmjga78lvd077wrf6zpi3jn36ml9v-dbus-1.14.10 already parsed
_addToLuaPath called for dir /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev already parsed
_addToLuaPath called for dir /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
/nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev already parsed
_addToLuaPath called for dir /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1
/nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1 already parsed
_addToLuaPath called for dir /nix/store/w661s7ai2rbh411r3w94fbfp802xnz8y-libffi-3.4.6-dev
/nix/store/w661s7ai2rbh411r3w94fbfp802xnz8y-libffi-3.4.6-dev already parsed
_addToLuaPath called for dir /nix/store/r04wysx6yl7ys1rdv1b1lih6in1810r0-libffi-3.4.6
/nix/store/r04wysx6yl7ys1rdv1b1lih6in1810r0-libffi-3.4.6 already parsed
_addToLuaPath called for dir /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5 already parsed
_addToLuaPath called for dir /nix/store/ym52wgq3kyp6c3sy27qnzd4g81i4d5v6-glibc-iconv-2.40
/nix/store/ym52wgq3kyp6c3sy27qnzd4g81i4d5v6-glibc-iconv-2.40 already parsed
_addToLuaPath called for dir /nix/store/cyyixzc8vksa3snrhrfjd7292v010g3w-glib-2.82.1-bin
/nix/store/cyyixzc8vksa3snrhrfjd7292v010g3w-glib-2.82.1-bin already parsed
_addToLuaPath called for dir /nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1
/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1 already parsed
_addToLuaPath called for dir /nix/store/snk2ra4xgdb4pjf451yka2khwhxnrl62-at-spi2-core-2.54.0
/nix/store/snk2ra4xgdb4pjf451yka2khwhxnrl62-at-spi2-core-2.54.0 already parsed
_addToLuaPath called for dir /nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev
/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev already parsed
_addToLuaPath called for dir /nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev
/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev already parsed
_addToLuaPath called for dir /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev already parsed
_addToLuaPath called for dir /nix/store/8b6a13p92vfxl4v4wjjj2aznknzac35z-bzip2-1.0.8-dev
/nix/store/8b6a13p92vfxl4v4wjjj2aznknzac35z-bzip2-1.0.8-dev already parsed
_addToLuaPath called for dir /nix/store/mglixp03lsp0w986svwdvm7vcy17rdax-bzip2-1.0.8-bin
/nix/store/mglixp03lsp0w986svwdvm7vcy17rdax-bzip2-1.0.8-bin already parsed
_addToLuaPath called for dir /nix/store/ivl2v8rgg7qh1jkj5pwpqycax3rc2hnl-bzip2-1.0.8
/nix/store/ivl2v8rgg7qh1jkj5pwpqycax3rc2hnl-bzip2-1.0.8 already parsed
_addToLuaPath called for dir /nix/store/kp75hjgjw7mas6irhf4dqpdlkhqhzix4-brotli-1.1.0-dev
/nix/store/kp75hjgjw7mas6irhf4dqpdlkhqhzix4-brotli-1.1.0-dev already parsed
_addToLuaPath called for dir /nix/store/8zvalh0pmrmzypynv2gh8mw1vkkys19i-brotli-1.1.0-lib
/nix/store/8zvalh0pmrmzypynv2gh8mw1vkkys19i-brotli-1.1.0-lib already parsed
_addToLuaPath called for dir /nix/store/kcd3nbf8iklwi5djyjyqg4k55cgf0xbp-brotli-1.1.0
/nix/store/kcd3nbf8iklwi5djyjyqg4k55cgf0xbp-brotli-1.1.0 already parsed
_addToLuaPath called for dir /nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev
/nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev already parsed
_addToLuaPath called for dir /nix/store/ayk2mh02j7wrvgx17155xcwvpmgrzzka-libpng-apng-1.6.43
/nix/store/ayk2mh02j7wrvgx17155xcwvpmgrzzka-libpng-apng-1.6.43 already parsed
_addToLuaPath called for dir /nix/store/6h3h8437bqlcc54awn05jpswgps35j5r-freetype-2.13.3
/nix/store/6h3h8437bqlcc54awn05jpswgps35j5r-freetype-2.13.3 already parsed
_addToLuaPath called for dir /nix/store/16fy9662jywzflidzljg08443zfkgq8v-fontconfig-2.15.0-bin
/nix/store/16fy9662jywzflidzljg08443zfkgq8v-fontconfig-2.15.0-bin already parsed
_addToLuaPath called for dir /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib
/nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib already parsed
_addToLuaPath called for dir /nix/store/5z7yxa99nghyvjrqspzlimgfsydc2an7-pixman-0.44.2
/nix/store/5z7yxa99nghyvjrqspzlimgfsydc2an7-pixman-0.44.2 already parsed
_addToLuaPath called for dir /nix/store/hydpb5y96v36460hwj66xckxp64qdwcd-libXext-1.3.6-dev
/nix/store/hydpb5y96v36460hwj66xckxp64qdwcd-libXext-1.3.6-dev already parsed
_addToLuaPath called for dir /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1 already parsed
_addToLuaPath called for dir /nix/store/s0q07j6sqwif67pq2yjazqgc74mwyi54-libXau-1.0.11-dev
/nix/store/s0q07j6sqwif67pq2yjazqgc74mwyi54-libXau-1.0.11-dev already parsed
_addToLuaPath called for dir /nix/store/hjbxiwsc587b8dc6v6pisa34aj10hq23-libXau-1.0.11
/nix/store/hjbxiwsc587b8dc6v6pisa34aj10hq23-libXau-1.0.11 already parsed
_addToLuaPath called for dir /nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6
/nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6 already parsed
_addToLuaPath called for dir /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
/nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev already parsed
_addToLuaPath called for dir /nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev
/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev already parsed
_addToLuaPath called for dir /nix/store/dip0xkz4xdlvxc3r70hkv5x8780pq0gr-libxcb-1.17.0-dev
/nix/store/dip0xkz4xdlvxc3r70hkv5x8780pq0gr-libxcb-1.17.0-dev already parsed
_addToLuaPath called for dir /nix/store/2j3c18398phz5c1376x2qvva8gx9g551-libxcb-1.17.0
/nix/store/2j3c18398phz5c1376x2qvva8gx9g551-libxcb-1.17.0 already parsed
_addToLuaPath called for dir /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10
/nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10 already parsed
_addToLuaPath called for dir /nix/store/l995bym22hcz8j97758pl0rdpczd7r7c-libXrender-0.9.11
/nix/store/l995bym22hcz8j97758pl0rdpczd7r7c-libXrender-0.9.11 already parsed
_addToLuaPath called for dir /nix/store/gabcx8gnanf8pnb8qld978nq35qa50bq-cairo-1.18.2
/nix/store/gabcx8gnanf8pnb8qld978nq35qa50bq-cairo-1.18.2 already parsed
_addToLuaPath called for dir /nix/store/l4z6pipsj52civvrcy8sypy3cyjhin2c-fribidi-1.0.16-dev
/nix/store/l4z6pipsj52civvrcy8sypy3cyjhin2c-fribidi-1.0.16-dev already parsed
_addToLuaPath called for dir /nix/store/7mj44s84k3d3wy2rc6bz10y1135f9ips-fribidi-1.0.16
/nix/store/7mj44s84k3d3wy2rc6bz10y1135f9ips-fribidi-1.0.16 already parsed
_addToLuaPath called for dir /nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev
/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev already parsed
_addToLuaPath called for dir /nix/store/yv9s42q6q88s75arhbqp6i7ixcyb7rpn-libtiff-4.7.0-dev
/nix/store/yv9s42q6q88s75arhbqp6i7ixcyb7rpn-libtiff-4.7.0-dev already parsed
_addToLuaPath called for dir /nix/store/03vb8v0mmr98b2rh11klsyd5xhmk0wd2-libdeflate-1.22
/nix/store/03vb8v0mmr98b2rh11klsyd5xhmk0wd2-libdeflate-1.22 already parsed
_addToLuaPath called for dir /nix/store/6sxnhzr0i1r6bysqm4p9smvq4gjj2s60-libjpeg-turbo-3.0.4-dev
/nix/store/6sxnhzr0i1r6bysqm4p9smvq4gjj2s60-libjpeg-turbo-3.0.4-dev already parsed
_addToLuaPath called for dir /nix/store/v4kqr0bx2d6acb2bxmj4ck71mxjy9i10-libjpeg-turbo-3.0.4-bin
/nix/store/v4kqr0bx2d6acb2bxmj4ck71mxjy9i10-libjpeg-turbo-3.0.4-bin already parsed
_addToLuaPath called for dir /nix/store/jiiih03zpspc2lgcihz79yq0gd28zqqv-libjpeg-turbo-3.0.4
/nix/store/jiiih03zpspc2lgcihz79yq0gd28zqqv-libjpeg-turbo-3.0.4 already parsed
_addToLuaPath called for dir /nix/store/mmah8dm69x4rj9zhpf0nawrlr6wwnmpp-libwebp-1.4.0
/nix/store/mmah8dm69x4rj9zhpf0nawrlr6wwnmpp-libwebp-1.4.0 already parsed
_addToLuaPath called for dir /nix/store/26153nk3n2qm4ql1dkldzxcyb46r11as-xz-5.6.3-dev
/nix/store/26153nk3n2qm4ql1dkldzxcyb46r11as-xz-5.6.3-dev already parsed
_addToLuaPath called for dir /nix/store/h18s640fnhhj2qdh5vivcfbxvz377srg-xz-5.6.3-bin
/nix/store/h18s640fnhhj2qdh5vivcfbxvz377srg-xz-5.6.3-bin already parsed
_addToLuaPath called for dir /nix/store/c2njy6bv84kw1i4bjf5k5gn7gz8hn57n-xz-5.6.3
/nix/store/c2njy6bv84kw1i4bjf5k5gn7gz8hn57n-xz-5.6.3 already parsed
_addToLuaPath called for dir /nix/store/v4wsjzlrhzxra6dlzzwcpd6br55z10fd-zstd-1.5.6-dev
/nix/store/v4wsjzlrhzxra6dlzzwcpd6br55z10fd-zstd-1.5.6-dev already parsed
_addToLuaPath called for dir /nix/store/gxn6if7mzv1fqq2hlsl9nfqvx5ahszg7-zstd-1.5.6-bin
/nix/store/gxn6if7mzv1fqq2hlsl9nfqvx5ahszg7-zstd-1.5.6-bin already parsed
_addToLuaPath called for dir /nix/store/s0zynhz13rhg0gg8cy0ga4c0lnv3yqdn-zstd-1.5.6
/nix/store/s0zynhz13rhg0gg8cy0ga4c0lnv3yqdn-zstd-1.5.6 already parsed
_addToLuaPath called for dir /nix/store/sf8b71w6f9r0fb3ya6ymnn7gpxdrjfzw-libtiff-4.7.0-bin
/nix/store/sf8b71w6f9r0fb3ya6ymnn7gpxdrjfzw-libtiff-4.7.0-bin already parsed
_addToLuaPath called for dir /nix/store/bq3k3dc1zmb4apnsz8l8z4lwlb8kh2lf-libtiff-4.7.0
/nix/store/bq3k3dc1zmb4apnsz8l8z4lwlb8kh2lf-libtiff-4.7.0 already parsed
_addToLuaPath called for dir /nix/store/zfk34qfn5ps4skkzs1ijlbdfsg7cd4xm-gdk-pixbuf-2.42.12
/nix/store/zfk34qfn5ps4skkzs1ijlbdfsg7cd4xm-gdk-pixbuf-2.42.12 already parsed
_addToLuaPath called for dir /nix/store/l8x0x87qb2y5j71ff42nbnsqd6jpgdz8-gsettings-desktop-schemas-47.1
/nix/store/l8x0x87qb2y5j71ff42nbnsqd6jpgdz8-gsettings-desktop-schemas-47.1 already parsed
_addToLuaPath called for dir /nix/store/5wcapmkm5xpm08qca6cfry8zv8wynw59-libICE-1.1.1-dev
/nix/store/5wcapmkm5xpm08qca6cfry8zv8wynw59-libICE-1.1.1-dev already parsed
_addToLuaPath called for dir /nix/store/yvj2adfbgx75k7lpfy1wcpsqlyawcimx-libICE-1.1.1
/nix/store/yvj2adfbgx75k7lpfy1wcpsqlyawcimx-libICE-1.1.1 already parsed
_addToLuaPath called for dir /nix/store/h1va4kl3wl9i269z128w1j3la85052xm-libSM-1.2.4-dev
/nix/store/h1va4kl3wl9i269z128w1j3la85052xm-libSM-1.2.4-dev already parsed
_addToLuaPath called for dir /nix/store/7b7812zb655pjc9pn6836dg3894hkrli-libSM-1.2.4
/nix/store/7b7812zb655pjc9pn6836dg3894hkrli-libSM-1.2.4 already parsed
_addToLuaPath called for dir /nix/store/h54g39nsqb3niqvaqswfqmb66xmsafzk-libXcomposite-0.4.6-dev
/nix/store/h54g39nsqb3niqvaqswfqmb66xmsafzk-libXcomposite-0.4.6-dev already parsed
_addToLuaPath called for dir /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
/nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev already parsed
_addToLuaPath called for dir /nix/store/ccxvdxia24ahl9digx34c0hi7458clny-libXfixes-6.0.1
/nix/store/ccxvdxia24ahl9digx34c0hi7458clny-libXfixes-6.0.1 already parsed
_addToLuaPath called for dir /nix/store/dmrsv3wmp6d5yj809rq9m71sc7f4vf7p-libXcomposite-0.4.6
/nix/store/dmrsv3wmp6d5yj809rq9m71sc7f4vf7p-libXcomposite-0.4.6 already parsed
_addToLuaPath called for dir /nix/store/85izidl79nzjfww2qmirr56bf6d4rvqq-libXcursor-1.2.3-dev
/nix/store/85izidl79nzjfww2qmirr56bf6d4rvqq-libXcursor-1.2.3-dev already parsed
_addToLuaPath called for dir /nix/store/7pp9bjg41wjh83fpqjgv7lc4jmp8ymfk-libXcursor-1.2.3
/nix/store/7pp9bjg41wjh83fpqjgv7lc4jmp8ymfk-libXcursor-1.2.3 already parsed
_addToLuaPath called for dir /nix/store/ks4zgc18478bizwsia1kng3b4k9pm1yw-libXdamage-1.1.6-dev
/nix/store/ks4zgc18478bizwsia1kng3b4k9pm1yw-libXdamage-1.1.6-dev already parsed
_addToLuaPath called for dir /nix/store/fqdqqdgzx5nspa41dg58rb2949wvmk88-libXdamage-1.1.6
/nix/store/fqdqqdgzx5nspa41dg58rb2949wvmk88-libXdamage-1.1.6 already parsed
_addToLuaPath called for dir /nix/store/rk7hla6dk2iry0p0jn41rvj93k79a308-libXi-1.8.2-dev
/nix/store/rk7hla6dk2iry0p0jn41rvj93k79a308-libXi-1.8.2-dev already parsed
_addToLuaPath called for dir /nix/store/6h09wqqg2y4gnjlcq48qkxdsgdhgfnjh-libXi-1.8.2
/nix/store/6h09wqqg2y4gnjlcq48qkxdsgdhgfnjh-libXi-1.8.2 already parsed
_addToLuaPath called for dir /nix/store/ib9zkr8ljl73nva9nhnlvg91yp9kn1mz-libXrandr-1.5.4-dev
/nix/store/ib9zkr8ljl73nva9nhnlvg91yp9kn1mz-libXrandr-1.5.4-dev already parsed
_addToLuaPath called for dir /nix/store/d9mc7nmn41adr2y45i8rncycg2ih96jd-libXrandr-1.5.4
/nix/store/d9mc7nmn41adr2y45i8rncycg2ih96jd-libXrandr-1.5.4 already parsed
_addToLuaPath called for dir /nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev
/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev already parsed
_addToLuaPath called for dir /nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev
/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev already parsed
_addToLuaPath called for dir /nix/store/7ikw1adxlhvgx7gr79lgsza11j4nj12n-graphite2-1.3.14-dev
/nix/store/7ikw1adxlhvgx7gr79lgsza11j4nj12n-graphite2-1.3.14-dev already parsed
_addToLuaPath called for dir /nix/store/gfg5gjsvri5zf4b7lx3vjnrmni9ahb0g-graphite2-1.3.14
/nix/store/gfg5gjsvri5zf4b7lx3vjnrmni9ahb0g-graphite2-1.3.14 already parsed
_addToLuaPath called for dir /nix/store/p3g167rbg9zysllq7g1r44y5pz8r4k5r-harfbuzz-10.1.0
/nix/store/p3g167rbg9zysllq7g1r44y5pz8r4k5r-harfbuzz-10.1.0 already parsed
_addToLuaPath called for dir /nix/store/s870yfwqbx8ddnkh1ak40p5an906g7ck-libXft-2.3.8-dev
/nix/store/s870yfwqbx8ddnkh1ak40p5an906g7ck-libXft-2.3.8-dev already parsed
_addToLuaPath called for dir /nix/store/yf0rrjirmz7kkcmw76af246y0m303dph-libXft-2.3.8
/nix/store/yf0rrjirmz7kkcmw76af246y0m303dph-libXft-2.3.8 already parsed
_addToLuaPath called for dir /nix/store/cff40gnjk686dysa01dhv15bpb9wjf8c-pango-1.54.0-bin
/nix/store/cff40gnjk686dysa01dhv15bpb9wjf8c-pango-1.54.0-bin already parsed
_addToLuaPath called for dir /nix/store/g09ks6j7h74m55nsr7v9i1m37j25r23b-pango-1.54.0
/nix/store/g09ks6j7h74m55nsr7v9i1m37j25r23b-pango-1.54.0 already parsed
_addToLuaPath called for dir /nix/store/wjpikbgivasi62j96csmdf5w00kkwnf9-libglvnd-1.7.0-dev
/nix/store/wjpikbgivasi62j96csmdf5w00kkwnf9-libglvnd-1.7.0-dev already parsed
_addToLuaPath called for dir /nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0
/nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0 already parsed
_addToLuaPath called for dir /nix/store/yan7xnjlp3l7pg82qz46b7z7x9za4flf-wayland-1.23.1-dev
/nix/store/yan7xnjlp3l7pg82qz46b7z7x9za4flf-wayland-1.23.1-dev already parsed
_addToLuaPath called for dir /nix/store/4vmlxm1pqgphcq6326ff5cz8ycawaagc-wayland-1.23.1
/nix/store/4vmlxm1pqgphcq6326ff5cz8ycawaagc-wayland-1.23.1 already parsed
_addToLuaPath called for dir /nix/store/6qkg40r0qb6z0n9rhkyzlibclpi5wbfj-wayland-protocols-1.38
/nix/store/6qkg40r0qb6z0n9rhkyzlibclpi5wbfj-wayland-protocols-1.38 already parsed
_addToLuaPath called for dir /nix/store/as1ryjnni86yl0bmn6bm5yji2lxaxgba-libXinerama-1.1.5-dev
/nix/store/as1ryjnni86yl0bmn6bm5yji2lxaxgba-libXinerama-1.1.5-dev already parsed
_addToLuaPath called for dir /nix/store/b5sm62yj9yxihcn5d1vp6vsrymqfja5i-libXinerama-1.1.5
/nix/store/b5sm62yj9yxihcn5d1vp6vsrymqfja5i-libXinerama-1.1.5 already parsed
_addToLuaPath called for dir /nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev
/nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev already parsed
_addToLuaPath called for dir /nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev
/nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev already parsed
_addToLuaPath called for dir /nix/store/ghb61mqc90qf1nx6kyahhhagicyxvcyg-gmp-with-cxx-6.3.0
/nix/store/ghb61mqc90qf1nx6kyahhhagicyxvcyg-gmp-with-cxx-6.3.0 already parsed
_addToLuaPath called for dir /nix/store/v8cr3bn9xj7zbri4v8y77qk7r6zlszkl-cups-2.4.11-lib
/nix/store/v8cr3bn9xj7zbri4v8y77qk7r6zlszkl-cups-2.4.11-lib already parsed
_addToLuaPath called for dir /nix/store/26fb46gwc5sbd045nj3dxw4zqpml359i-cups-2.4.11
/nix/store/26fb46gwc5sbd045nj3dxw4zqpml359i-cups-2.4.11 already parsed
_addToLuaPath called for dir /nix/store/0whdwl2a2jcykffs7p60h32khzlp2ksd-gtk+3-3.24.43
/nix/store/0whdwl2a2jcykffs7p60h32khzlp2ksd-gtk+3-3.24.43 already parsed
_addToLuaPath called for dir /nix/store/ymwk6q3ac91r731bv5z84bcw84l4m48m-librsvg-2.58.3-dev
/nix/store/ymwk6q3ac91r731bv5z84bcw84l4m48m-librsvg-2.58.3-dev already parsed
_addToLuaPath called for dir /nix/store/jqqqz068sps7lvf8skn34l2j7ajcybjk-librsvg-2.58.3
/nix/store/jqqqz068sps7lvf8skn34l2j7ajcybjk-librsvg-2.58.3 already parsed
_addToLuaPath called for dir /nix/store/srfxqk119fijwnprgsqvn68ys9kiw0bn-patchelf-0.15.0
_addToLuaPath called for dir /nix/store/d29r1bdmlvwmj52apgcdxfl1mm9c5782-update-autotools-gnu-config-scripts-hook
_addToLuaPath called for dir /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
_addToLuaPath called for dir /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
_addToLuaPath called for dir /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
_addToLuaPath called for dir /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
_addToLuaPath called for dir /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
_addToLuaPath called for dir /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
_addToLuaPath called for dir /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
_addToLuaPath called for dir /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
_addToLuaPath called for dir /nix/store/12lvf0c7xric9cny7slvf9cmhypl1p67-patch-shebangs.sh
_addToLuaPath called for dir /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
_addToLuaPath called for dir /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
_addToLuaPath called for dir /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
_addToLuaPath called for dir /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
_addToLuaPath called for dir /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116
newpath: /nix/store/srcmmqi8kxjfygd0hyy42c8hv6cws83b-binutils-wrapper-2.43.1
_addToLuaPath called for dir /nix/store/srcmmqi8kxjfygd0hyy42c8hv6cws83b-binutils-wrapper-2.43.1
_addToLuaPath called for dir /nix/store/srcmmqi8kxjfygd0hyy42c8hv6cws83b-binutils-wrapper-2.43.1
/nix/store/srcmmqi8kxjfygd0hyy42c8hv6cws83b-binutils-wrapper-2.43.1 already parsed
_addToLuaPath called for dir /nix/store/mscd24c452nh2vbnp67ywxj638sh9dl5-dconf-0.40.0-lib
_addToLuaPath called for dir /nix/store/f0qbspim8mzycf2df88sqvvmfnd7yxxj-boost-1.86.0-dev
newpath: /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0
_addToLuaPath called for dir /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0
_addToLuaPath called for dir /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0
/nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0 already parsed
_addToLuaPath called for dir /nix/store/vmlrmwhjgdlqg3v5d56mmjqkssdcigfs-ragel-6.10
_addToLuaPath called for dir /nix/store/83mcif21214qww80bdvazgfpfhxky409-lua-5.2.4
_addToLuaPath called for dir /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5
/nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5 already parsed
_addToLuaPath called for dir /nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2
/nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2 already parsed
_addToLuaPath called for dir /nix/store/0nmsi40rfxgv5r2c7673c9lv42rxvpb3-wrap-gapps-hook
/nix/store/0nmsi40rfxgv5r2c7673c9lv42rxvpb3-wrap-gapps-hook already parsed
_addToLuaPath called for dir /nix/store/ba8g7jzqh1ispk24ml5qlr7m9zvjw0bg-make-binary-wrapper-hook
/nix/store/ba8g7jzqh1ispk24ml5qlr7m9zvjw0bg-make-binary-wrapper-hook already parsed
_addToLuaPath called for dir /nix/store/qj9sknibkcml9b4v8gwljh4ph3yg9ssb-die-hook
/nix/store/qj9sknibkcml9b4v8gwljh4ph3yg9ssb-die-hook already parsed
_addToLuaPath called for dir /nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev
/nix/store/q71pkk2b2mg8n326cs0zdlwdil2b27fl-gtk+3-3.24.43-dev already parsed
_addToLuaPath called for dir /nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev
/nix/store/zviv60hd5v5qggfbl0n20nwlkzzvvyyq-at-spi2-core-2.54.0-dev already parsed
_addToLuaPath called for dir /nix/store/921p7wm9zhml92jdr1mqplfqsgjdxpqq-dbus-1.14.10-dev
/nix/store/921p7wm9zhml92jdr1mqplfqsgjdxpqq-dbus-1.14.10-dev already parsed
_addToLuaPath called for dir /nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev
/nix/store/gl44zqv3rn5waj6bmjfrmrv2xi3a34a0-expat-2.6.4-dev already parsed
_addToLuaPath called for dir /nix/store/5ayb629gzbkc3amm6zd5jp1aciprb2zs-expat-2.6.4
/nix/store/5ayb629gzbkc3amm6zd5jp1aciprb2zs-expat-2.6.4 already parsed
_addToLuaPath called for dir /nix/store/yilji2wsh4v7vlfayywxac36blq5jld4-dbus-1.14.10-lib
/nix/store/yilji2wsh4v7vlfayywxac36blq5jld4-dbus-1.14.10-lib already parsed
_addToLuaPath called for dir /nix/store/fizhmjga78lvd077wrf6zpi3jn36ml9v-dbus-1.14.10
/nix/store/fizhmjga78lvd077wrf6zpi3jn36ml9v-dbus-1.14.10 already parsed
_addToLuaPath called for dir /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev already parsed
_addToLuaPath called for dir /nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev
/nix/store/1lggwqzapn5mn49l9zy4h566ysv9kzdb-zlib-1.3.1-dev already parsed
_addToLuaPath called for dir /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1
/nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1 already parsed
_addToLuaPath called for dir /nix/store/w661s7ai2rbh411r3w94fbfp802xnz8y-libffi-3.4.6-dev
/nix/store/w661s7ai2rbh411r3w94fbfp802xnz8y-libffi-3.4.6-dev already parsed
_addToLuaPath called for dir /nix/store/r04wysx6yl7ys1rdv1b1lih6in1810r0-libffi-3.4.6
/nix/store/r04wysx6yl7ys1rdv1b1lih6in1810r0-libffi-3.4.6 already parsed
_addToLuaPath called for dir /nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5
/nix/store/9a46kza0vbb4vdsdmpzbdc7f31y7hs0i-gettext-0.22.5 already parsed
_addToLuaPath called for dir /nix/store/ym52wgq3kyp6c3sy27qnzd4g81i4d5v6-glibc-iconv-2.40
/nix/store/ym52wgq3kyp6c3sy27qnzd4g81i4d5v6-glibc-iconv-2.40 already parsed
_addToLuaPath called for dir /nix/store/cyyixzc8vksa3snrhrfjd7292v010g3w-glib-2.82.1-bin
/nix/store/cyyixzc8vksa3snrhrfjd7292v010g3w-glib-2.82.1-bin already parsed
_addToLuaPath called for dir /nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1
/nix/store/rb870mk51kxlxq9crkldzs8n4vwr9sk4-glib-2.82.1 already parsed
_addToLuaPath called for dir /nix/store/snk2ra4xgdb4pjf451yka2khwhxnrl62-at-spi2-core-2.54.0
/nix/store/snk2ra4xgdb4pjf451yka2khwhxnrl62-at-spi2-core-2.54.0 already parsed
_addToLuaPath called for dir /nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev
/nix/store/l0np4qv5260igzj1z5cz4j936i29bn1j-cairo-1.18.2-dev already parsed
_addToLuaPath called for dir /nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev
/nix/store/x6wh1a1xnyzvh4k0x6ggdr8w9w38zl52-fontconfig-2.15.0-dev already parsed
_addToLuaPath called for dir /nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev
/nix/store/wc97xp20zf23vx6rj65ah6knqpqwn9bn-freetype-2.13.3-dev already parsed
_addToLuaPath called for dir /nix/store/8b6a13p92vfxl4v4wjjj2aznknzac35z-bzip2-1.0.8-dev
/nix/store/8b6a13p92vfxl4v4wjjj2aznknzac35z-bzip2-1.0.8-dev already parsed
_addToLuaPath called for dir /nix/store/mglixp03lsp0w986svwdvm7vcy17rdax-bzip2-1.0.8-bin
/nix/store/mglixp03lsp0w986svwdvm7vcy17rdax-bzip2-1.0.8-bin already parsed
_addToLuaPath called for dir /nix/store/ivl2v8rgg7qh1jkj5pwpqycax3rc2hnl-bzip2-1.0.8
/nix/store/ivl2v8rgg7qh1jkj5pwpqycax3rc2hnl-bzip2-1.0.8 already parsed
_addToLuaPath called for dir /nix/store/kp75hjgjw7mas6irhf4dqpdlkhqhzix4-brotli-1.1.0-dev
/nix/store/kp75hjgjw7mas6irhf4dqpdlkhqhzix4-brotli-1.1.0-dev already parsed
_addToLuaPath called for dir /nix/store/8zvalh0pmrmzypynv2gh8mw1vkkys19i-brotli-1.1.0-lib
/nix/store/8zvalh0pmrmzypynv2gh8mw1vkkys19i-brotli-1.1.0-lib already parsed
_addToLuaPath called for dir /nix/store/kcd3nbf8iklwi5djyjyqg4k55cgf0xbp-brotli-1.1.0
/nix/store/kcd3nbf8iklwi5djyjyqg4k55cgf0xbp-brotli-1.1.0 already parsed
_addToLuaPath called for dir /nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev
/nix/store/j0cx534qlwqdinajjm4f7l3c2460785l-libpng-apng-1.6.43-dev already parsed
_addToLuaPath called for dir /nix/store/ayk2mh02j7wrvgx17155xcwvpmgrzzka-libpng-apng-1.6.43
/nix/store/ayk2mh02j7wrvgx17155xcwvpmgrzzka-libpng-apng-1.6.43 already parsed
_addToLuaPath called for dir /nix/store/6h3h8437bqlcc54awn05jpswgps35j5r-freetype-2.13.3
/nix/store/6h3h8437bqlcc54awn05jpswgps35j5r-freetype-2.13.3 already parsed
_addToLuaPath called for dir /nix/store/16fy9662jywzflidzljg08443zfkgq8v-fontconfig-2.15.0-bin
/nix/store/16fy9662jywzflidzljg08443zfkgq8v-fontconfig-2.15.0-bin already parsed
_addToLuaPath called for dir /nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib
/nix/store/rbv8d3qlvfij22qiarxbfy4z8b4j9dr6-fontconfig-2.15.0-lib already parsed
_addToLuaPath called for dir /nix/store/5z7yxa99nghyvjrqspzlimgfsydc2an7-pixman-0.44.2
/nix/store/5z7yxa99nghyvjrqspzlimgfsydc2an7-pixman-0.44.2 already parsed
_addToLuaPath called for dir /nix/store/hydpb5y96v36460hwj66xckxp64qdwcd-libXext-1.3.6-dev
/nix/store/hydpb5y96v36460hwj66xckxp64qdwcd-libXext-1.3.6-dev already parsed
_addToLuaPath called for dir /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1
/nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1 already parsed
_addToLuaPath called for dir /nix/store/s0q07j6sqwif67pq2yjazqgc74mwyi54-libXau-1.0.11-dev
/nix/store/s0q07j6sqwif67pq2yjazqgc74mwyi54-libXau-1.0.11-dev already parsed
_addToLuaPath called for dir /nix/store/hjbxiwsc587b8dc6v6pisa34aj10hq23-libXau-1.0.11
/nix/store/hjbxiwsc587b8dc6v6pisa34aj10hq23-libXau-1.0.11 already parsed
_addToLuaPath called for dir /nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6
/nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6 already parsed
_addToLuaPath called for dir /nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev
/nix/store/7h0bwad5052ghkhnbax91jzc0gc1i03j-libXrender-0.9.11-dev already parsed
_addToLuaPath called for dir /nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev
/nix/store/2p1gkzwz2lq6vv67579vh4bllw1psqk8-libX11-1.8.10-dev already parsed
_addToLuaPath called for dir /nix/store/dip0xkz4xdlvxc3r70hkv5x8780pq0gr-libxcb-1.17.0-dev
/nix/store/dip0xkz4xdlvxc3r70hkv5x8780pq0gr-libxcb-1.17.0-dev already parsed
_addToLuaPath called for dir /nix/store/2j3c18398phz5c1376x2qvva8gx9g551-libxcb-1.17.0
/nix/store/2j3c18398phz5c1376x2qvva8gx9g551-libxcb-1.17.0 already parsed
_addToLuaPath called for dir /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10
/nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10 already parsed
_addToLuaPath called for dir /nix/store/l995bym22hcz8j97758pl0rdpczd7r7c-libXrender-0.9.11
/nix/store/l995bym22hcz8j97758pl0rdpczd7r7c-libXrender-0.9.11 already parsed
_addToLuaPath called for dir /nix/store/gabcx8gnanf8pnb8qld978nq35qa50bq-cairo-1.18.2
/nix/store/gabcx8gnanf8pnb8qld978nq35qa50bq-cairo-1.18.2 already parsed
_addToLuaPath called for dir /nix/store/l4z6pipsj52civvrcy8sypy3cyjhin2c-fribidi-1.0.16-dev
/nix/store/l4z6pipsj52civvrcy8sypy3cyjhin2c-fribidi-1.0.16-dev already parsed
_addToLuaPath called for dir /nix/store/7mj44s84k3d3wy2rc6bz10y1135f9ips-fribidi-1.0.16
/nix/store/7mj44s84k3d3wy2rc6bz10y1135f9ips-fribidi-1.0.16 already parsed
_addToLuaPath called for dir /nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev
/nix/store/v5flgachjhgvsxqxqi8hnpi19cnbgfwc-gdk-pixbuf-2.42.12-dev already parsed
_addToLuaPath called for dir /nix/store/yv9s42q6q88s75arhbqp6i7ixcyb7rpn-libtiff-4.7.0-dev
/nix/store/yv9s42q6q88s75arhbqp6i7ixcyb7rpn-libtiff-4.7.0-dev already parsed
_addToLuaPath called for dir /nix/store/03vb8v0mmr98b2rh11klsyd5xhmk0wd2-libdeflate-1.22
/nix/store/03vb8v0mmr98b2rh11klsyd5xhmk0wd2-libdeflate-1.22 already parsed
_addToLuaPath called for dir /nix/store/6sxnhzr0i1r6bysqm4p9smvq4gjj2s60-libjpeg-turbo-3.0.4-dev
/nix/store/6sxnhzr0i1r6bysqm4p9smvq4gjj2s60-libjpeg-turbo-3.0.4-dev already parsed
_addToLuaPath called for dir /nix/store/v4kqr0bx2d6acb2bxmj4ck71mxjy9i10-libjpeg-turbo-3.0.4-bin
/nix/store/v4kqr0bx2d6acb2bxmj4ck71mxjy9i10-libjpeg-turbo-3.0.4-bin already parsed
_addToLuaPath called for dir /nix/store/jiiih03zpspc2lgcihz79yq0gd28zqqv-libjpeg-turbo-3.0.4
/nix/store/jiiih03zpspc2lgcihz79yq0gd28zqqv-libjpeg-turbo-3.0.4 already parsed
_addToLuaPath called for dir /nix/store/mmah8dm69x4rj9zhpf0nawrlr6wwnmpp-libwebp-1.4.0
/nix/store/mmah8dm69x4rj9zhpf0nawrlr6wwnmpp-libwebp-1.4.0 already parsed
_addToLuaPath called for dir /nix/store/26153nk3n2qm4ql1dkldzxcyb46r11as-xz-5.6.3-dev
/nix/store/26153nk3n2qm4ql1dkldzxcyb46r11as-xz-5.6.3-dev already parsed
_addToLuaPath called for dir /nix/store/h18s640fnhhj2qdh5vivcfbxvz377srg-xz-5.6.3-bin
/nix/store/h18s640fnhhj2qdh5vivcfbxvz377srg-xz-5.6.3-bin already parsed
_addToLuaPath called for dir /nix/store/c2njy6bv84kw1i4bjf5k5gn7gz8hn57n-xz-5.6.3
/nix/store/c2njy6bv84kw1i4bjf5k5gn7gz8hn57n-xz-5.6.3 already parsed
_addToLuaPath called for dir /nix/store/v4wsjzlrhzxra6dlzzwcpd6br55z10fd-zstd-1.5.6-dev
/nix/store/v4wsjzlrhzxra6dlzzwcpd6br55z10fd-zstd-1.5.6-dev already parsed
_addToLuaPath called for dir /nix/store/gxn6if7mzv1fqq2hlsl9nfqvx5ahszg7-zstd-1.5.6-bin
/nix/store/gxn6if7mzv1fqq2hlsl9nfqvx5ahszg7-zstd-1.5.6-bin already parsed
_addToLuaPath called for dir /nix/store/s0zynhz13rhg0gg8cy0ga4c0lnv3yqdn-zstd-1.5.6
/nix/store/s0zynhz13rhg0gg8cy0ga4c0lnv3yqdn-zstd-1.5.6 already parsed
_addToLuaPath called for dir /nix/store/sf8b71w6f9r0fb3ya6ymnn7gpxdrjfzw-libtiff-4.7.0-bin
/nix/store/sf8b71w6f9r0fb3ya6ymnn7gpxdrjfzw-libtiff-4.7.0-bin already parsed
_addToLuaPath called for dir /nix/store/bq3k3dc1zmb4apnsz8l8z4lwlb8kh2lf-libtiff-4.7.0
/nix/store/bq3k3dc1zmb4apnsz8l8z4lwlb8kh2lf-libtiff-4.7.0 already parsed
_addToLuaPath called for dir /nix/store/zfk34qfn5ps4skkzs1ijlbdfsg7cd4xm-gdk-pixbuf-2.42.12
/nix/store/zfk34qfn5ps4skkzs1ijlbdfsg7cd4xm-gdk-pixbuf-2.42.12 already parsed
_addToLuaPath called for dir /nix/store/l8x0x87qb2y5j71ff42nbnsqd6jpgdz8-gsettings-desktop-schemas-47.1
/nix/store/l8x0x87qb2y5j71ff42nbnsqd6jpgdz8-gsettings-desktop-schemas-47.1 already parsed
_addToLuaPath called for dir /nix/store/5wcapmkm5xpm08qca6cfry8zv8wynw59-libICE-1.1.1-dev
/nix/store/5wcapmkm5xpm08qca6cfry8zv8wynw59-libICE-1.1.1-dev already parsed
_addToLuaPath called for dir /nix/store/yvj2adfbgx75k7lpfy1wcpsqlyawcimx-libICE-1.1.1
/nix/store/yvj2adfbgx75k7lpfy1wcpsqlyawcimx-libICE-1.1.1 already parsed
_addToLuaPath called for dir /nix/store/h1va4kl3wl9i269z128w1j3la85052xm-libSM-1.2.4-dev
/nix/store/h1va4kl3wl9i269z128w1j3la85052xm-libSM-1.2.4-dev already parsed
_addToLuaPath called for dir /nix/store/7b7812zb655pjc9pn6836dg3894hkrli-libSM-1.2.4
/nix/store/7b7812zb655pjc9pn6836dg3894hkrli-libSM-1.2.4 already parsed
_addToLuaPath called for dir /nix/store/h54g39nsqb3niqvaqswfqmb66xmsafzk-libXcomposite-0.4.6-dev
/nix/store/h54g39nsqb3niqvaqswfqmb66xmsafzk-libXcomposite-0.4.6-dev already parsed
_addToLuaPath called for dir /nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev
/nix/store/s8sldsib0bcd0l00cxrd92dyz32x646n-libXfixes-6.0.1-dev already parsed
_addToLuaPath called for dir /nix/store/ccxvdxia24ahl9digx34c0hi7458clny-libXfixes-6.0.1
/nix/store/ccxvdxia24ahl9digx34c0hi7458clny-libXfixes-6.0.1 already parsed
_addToLuaPath called for dir /nix/store/dmrsv3wmp6d5yj809rq9m71sc7f4vf7p-libXcomposite-0.4.6
/nix/store/dmrsv3wmp6d5yj809rq9m71sc7f4vf7p-libXcomposite-0.4.6 already parsed
_addToLuaPath called for dir /nix/store/85izidl79nzjfww2qmirr56bf6d4rvqq-libXcursor-1.2.3-dev
/nix/store/85izidl79nzjfww2qmirr56bf6d4rvqq-libXcursor-1.2.3-dev already parsed
_addToLuaPath called for dir /nix/store/7pp9bjg41wjh83fpqjgv7lc4jmp8ymfk-libXcursor-1.2.3
/nix/store/7pp9bjg41wjh83fpqjgv7lc4jmp8ymfk-libXcursor-1.2.3 already parsed
_addToLuaPath called for dir /nix/store/ks4zgc18478bizwsia1kng3b4k9pm1yw-libXdamage-1.1.6-dev
/nix/store/ks4zgc18478bizwsia1kng3b4k9pm1yw-libXdamage-1.1.6-dev already parsed
_addToLuaPath called for dir /nix/store/fqdqqdgzx5nspa41dg58rb2949wvmk88-libXdamage-1.1.6
/nix/store/fqdqqdgzx5nspa41dg58rb2949wvmk88-libXdamage-1.1.6 already parsed
_addToLuaPath called for dir /nix/store/rk7hla6dk2iry0p0jn41rvj93k79a308-libXi-1.8.2-dev
/nix/store/rk7hla6dk2iry0p0jn41rvj93k79a308-libXi-1.8.2-dev already parsed
_addToLuaPath called for dir /nix/store/6h09wqqg2y4gnjlcq48qkxdsgdhgfnjh-libXi-1.8.2
/nix/store/6h09wqqg2y4gnjlcq48qkxdsgdhgfnjh-libXi-1.8.2 already parsed
_addToLuaPath called for dir /nix/store/ib9zkr8ljl73nva9nhnlvg91yp9kn1mz-libXrandr-1.5.4-dev
/nix/store/ib9zkr8ljl73nva9nhnlvg91yp9kn1mz-libXrandr-1.5.4-dev already parsed
_addToLuaPath called for dir /nix/store/d9mc7nmn41adr2y45i8rncycg2ih96jd-libXrandr-1.5.4
/nix/store/d9mc7nmn41adr2y45i8rncycg2ih96jd-libXrandr-1.5.4 already parsed
_addToLuaPath called for dir /nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev
/nix/store/akxwqfa5h9n4giv2zp04m3v4ngabb18j-pango-1.54.0-dev already parsed
_addToLuaPath called for dir /nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev
/nix/store/9w2ars9rx8k0y48pq9fbmqxypmmfga3q-harfbuzz-10.1.0-dev already parsed
_addToLuaPath called for dir /nix/store/7ikw1adxlhvgx7gr79lgsza11j4nj12n-graphite2-1.3.14-dev
/nix/store/7ikw1adxlhvgx7gr79lgsza11j4nj12n-graphite2-1.3.14-dev already parsed
_addToLuaPath called for dir /nix/store/gfg5gjsvri5zf4b7lx3vjnrmni9ahb0g-graphite2-1.3.14
/nix/store/gfg5gjsvri5zf4b7lx3vjnrmni9ahb0g-graphite2-1.3.14 already parsed
_addToLuaPath called for dir /nix/store/p3g167rbg9zysllq7g1r44y5pz8r4k5r-harfbuzz-10.1.0
/nix/store/p3g167rbg9zysllq7g1r44y5pz8r4k5r-harfbuzz-10.1.0 already parsed
_addToLuaPath called for dir /nix/store/s870yfwqbx8ddnkh1ak40p5an906g7ck-libXft-2.3.8-dev
/nix/store/s870yfwqbx8ddnkh1ak40p5an906g7ck-libXft-2.3.8-dev already parsed
_addToLuaPath called for dir /nix/store/yf0rrjirmz7kkcmw76af246y0m303dph-libXft-2.3.8
/nix/store/yf0rrjirmz7kkcmw76af246y0m303dph-libXft-2.3.8 already parsed
_addToLuaPath called for dir /nix/store/cff40gnjk686dysa01dhv15bpb9wjf8c-pango-1.54.0-bin
/nix/store/cff40gnjk686dysa01dhv15bpb9wjf8c-pango-1.54.0-bin already parsed
_addToLuaPath called for dir /nix/store/g09ks6j7h74m55nsr7v9i1m37j25r23b-pango-1.54.0
/nix/store/g09ks6j7h74m55nsr7v9i1m37j25r23b-pango-1.54.0 already parsed
_addToLuaPath called for dir /nix/store/wjpikbgivasi62j96csmdf5w00kkwnf9-libglvnd-1.7.0-dev
/nix/store/wjpikbgivasi62j96csmdf5w00kkwnf9-libglvnd-1.7.0-dev already parsed
_addToLuaPath called for dir /nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0
/nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0 already parsed
_addToLuaPath called for dir /nix/store/yan7xnjlp3l7pg82qz46b7z7x9za4flf-wayland-1.23.1-dev
/nix/store/yan7xnjlp3l7pg82qz46b7z7x9za4flf-wayland-1.23.1-dev already parsed
_addToLuaPath called for dir /nix/store/4vmlxm1pqgphcq6326ff5cz8ycawaagc-wayland-1.23.1
/nix/store/4vmlxm1pqgphcq6326ff5cz8ycawaagc-wayland-1.23.1 already parsed
_addToLuaPath called for dir /nix/store/6qkg40r0qb6z0n9rhkyzlibclpi5wbfj-wayland-protocols-1.38
/nix/store/6qkg40r0qb6z0n9rhkyzlibclpi5wbfj-wayland-protocols-1.38 already parsed
_addToLuaPath called for dir /nix/store/as1ryjnni86yl0bmn6bm5yji2lxaxgba-libXinerama-1.1.5-dev
/nix/store/as1ryjnni86yl0bmn6bm5yji2lxaxgba-libXinerama-1.1.5-dev already parsed
_addToLuaPath called for dir /nix/store/b5sm62yj9yxihcn5d1vp6vsrymqfja5i-libXinerama-1.1.5
/nix/store/b5sm62yj9yxihcn5d1vp6vsrymqfja5i-libXinerama-1.1.5 already parsed
_addToLuaPath called for dir /nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev
/nix/store/ivby07lcyrl8qb23yiyws0l9dxbg6386-cups-2.4.11-dev already parsed
_addToLuaPath called for dir /nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev
/nix/store/5p5arwim42ci73rkwr412p3ab3jj37ic-gmp-with-cxx-6.3.0-dev already parsed
_addToLuaPath called for dir /nix/store/ghb61mqc90qf1nx6kyahhhagicyxvcyg-gmp-with-cxx-6.3.0
/nix/store/ghb61mqc90qf1nx6kyahhhagicyxvcyg-gmp-with-cxx-6.3.0 already parsed
_addToLuaPath called for dir /nix/store/v8cr3bn9xj7zbri4v8y77qk7r6zlszkl-cups-2.4.11-lib
/nix/store/v8cr3bn9xj7zbri4v8y77qk7r6zlszkl-cups-2.4.11-lib already parsed
_addToLuaPath called for dir /nix/store/26fb46gwc5sbd045nj3dxw4zqpml359i-cups-2.4.11
/nix/store/26fb46gwc5sbd045nj3dxw4zqpml359i-cups-2.4.11 already parsed
_addToLuaPath called for dir /nix/store/0whdwl2a2jcykffs7p60h32khzlp2ksd-gtk+3-3.24.43
/nix/store/0whdwl2a2jcykffs7p60h32khzlp2ksd-gtk+3-3.24.43 already parsed
_addToLuaPath called for dir /nix/store/ymwk6q3ac91r731bv5z84bcw84l4m48m-librsvg-2.58.3-dev
/nix/store/ymwk6q3ac91r731bv5z84bcw84l4m48m-librsvg-2.58.3-dev already parsed
_addToLuaPath called for dir /nix/store/jqqqz068sps7lvf8skn34l2j7ajcybjk-librsvg-2.58.3
/nix/store/jqqqz068sps7lvf8skn34l2j7ajcybjk-librsvg-2.58.3 already parsed
_addToLuaPath called for dir /nix/store/srfxqk119fijwnprgsqvn68ys9kiw0bn-patchelf-0.15.0
/nix/store/srfxqk119fijwnprgsqvn68ys9kiw0bn-patchelf-0.15.0 already parsed
_addToLuaPath called for dir /nix/store/d29r1bdmlvwmj52apgcdxfl1mm9c5782-update-autotools-gnu-config-scripts-hook
/nix/store/d29r1bdmlvwmj52apgcdxfl1mm9c5782-update-autotools-gnu-config-scripts-hook already parsed
_addToLuaPath called for dir /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
_addToLuaPath called for dir /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
_addToLuaPath called for dir /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
_addToLuaPath called for dir /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
_addToLuaPath called for dir /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
_addToLuaPath called for dir /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
_addToLuaPath called for dir /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
_addToLuaPath called for dir /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
_addToLuaPath called for dir /nix/store/12lvf0c7xric9cny7slvf9cmhypl1p67-patch-shebangs.sh
_addToLuaPath called for dir /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
_addToLuaPath called for dir /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
_addToLuaPath called for dir /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
_addToLuaPath called for dir /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
_addToLuaPath called for dir /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116
/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116 already parsed
_addToLuaPath called for dir /nix/store/srcmmqi8kxjfygd0hyy42c8hv6cws83b-binutils-wrapper-2.43.1
/nix/store/srcmmqi8kxjfygd0hyy42c8hv6cws83b-binutils-wrapper-2.43.1 already parsed
_addToLuaPath called for dir /nix/store/mscd24c452nh2vbnp67ywxj638sh9dl5-dconf-0.40.0-lib
/nix/store/mscd24c452nh2vbnp67ywxj638sh9dl5-dconf-0.40.0-lib already parsed
_addToLuaPath called for dir /nix/store/f0qbspim8mzycf2df88sqvvmfnd7yxxj-boost-1.86.0-dev
/nix/store/f0qbspim8mzycf2df88sqvvmfnd7yxxj-boost-1.86.0-dev already parsed
_addToLuaPath called for dir /nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0
/nix/store/j7614sg25vadwbids1fahg0rjhg2s4k8-boost-1.86.0 already parsed
_addToLuaPath called for dir /nix/store/vmlrmwhjgdlqg3v5d56mmjqkssdcigfs-ragel-6.10
/nix/store/vmlrmwhjgdlqg3v5d56mmjqkssdcigfs-ragel-6.10 already parsed
_addToLuaPath called for dir /nix/store/83mcif21214qww80bdvazgfpfhxky409-lua-5.2.4
/nix/store/83mcif21214qww80bdvazgfpfhxky409-lua-5.2.4 already parsed
Running phase: unpackPhase
unpacking source archive /nix/store/3g7zbcr98id6ns53sra2phjq77xn88ly-source
source root is source
Running phase: patchPhase
applying patch /nix/store/v69vk5pn74v5wfivfdsjj3lq1r6pimwd-dot-version.patch
patching file .version
applying patch /nix/store/j1z5qp2bf3r5w3ryf98lwgz8d818524w-buildfix.diff
patching file CMakeLists.txt
patching file source/ColorSpaceType.cpp
patching file source/Converter.cpp
patching file source/GlobalState.cpp
patching file source/layout/Layout.cpp
patching file source/lua/Color.cpp
patching file source/lua/ColorObject.cpp
patching file source/lua/DynvSystem.cpp
patching file source/lua/Extensions.cpp
patching file source/lua/GlobalState.cpp
patching file source/lua/I18N.cpp
patching file source/lua/Layout.cpp
patching file source/lua/Ref.cpp
patching file source/lua/Script.cpp
patching file source/test/Script.cpp
patching file source/uiDialogOptions.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/share/doc/gpick -DCMAKE_INSTALL_INFODIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/4mp9jmp856w8yabfpx9658dkg57dlnq7-gpick-0.3
-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Warning (dev) at CMakeLists.txt:24 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/f0qbspim8mzycf2df88sqvvmfnd7yxxj-boost-1.86.0-dev/lib/cmake/Boost-1.86.0/BoostConfig.cmake (found suitable version "1.86.0", minimum required is "1.58") found components: unit_test_framework
-- Found PkgConfig: /nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'gtk+-3.0>=3.0'
--   Found gtk+-3.0, version 3.24.43
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for one of the modules 'lua5.4>=5.4;lua5>=5.4;lua5.3>=5.3;lua5>=5.3;lua>=5.3;lua5.2>=5.2;lua>=5.2'
-- Checking for module 'expat>=1.0'
--   Found expat, version 2.6.4
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found Ragel: /nix/store/vmlrmwhjgdlqg3v5d56mmjqkssdcigfs-ragel-6.10/bin/ragel (found suitable version "6.10", minimum required is "6.9")
-- Configuring done (0.8s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j16 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
[  1%] Compiling state machine /build/source/build/CMakeFiles/TextFileParser.cpp
[  2%] Compiling translations /build/source/build/share/locale/cs/LC_MESSAGES/gpick.mo
[  2%] Compiling translations /build/source/build/share/locale/es/LC_MESSAGES/gpick.mo
[  2%] Building CXX object CMakeFiles/gpick-lua.dir/source/lua/Script.cpp.o
[  3%] Building CXX object CMakeFiles/gpick-common.dir/source/common/Format.cpp.o
[  5%] Building CXX object CMakeFiles/gpick-math.dir/source/math/Empty.cpp.o
[  5%] Compiling translations /build/source/build/share/locale/ru/LC_MESSAGES/gpick.mo
[  6%] Preparing translations /build/source/build/share/locale/cs/LC_MESSAGES/gpick.po
[  8%] Compiling translations /build/source/build/share/locale/sv/LC_MESSAGES/gpick.mo
[  8%] Preparing translations /build/source/build/share/locale/es/LC_MESSAGES/gpick.po
[ 10%] Preparing translations /build/source/build/share/locale/ru/LC_MESSAGES/gpick.po
[ 10%] Compiling translations /build/source/build/share/locale/lt/LC_MESSAGES/gpick.mo
[ 10%] Preparing translations /build/source/build/share/locale/sv/LC_MESSAGES/gpick.po
[ 11%] Preparing translations /build/source/build/share/locale/lt/LC_MESSAGES/gpick.po
[ 11%] Built target translations
[ 12%] Building CXX object CMakeFiles/gpick-parser.dir/CMakeFiles/TextFileParser.cpp.o
[ 12%] Building CXX object CMakeFiles/gpick-parser.dir/source/parser/TextFile.cpp.o
[ 12%] Built target prepare-translations
[ 12%] Built target gpick-math
[ 13%] Building CXX object CMakeFiles/gpick-color.dir/source/Color.cpp.o
[ 13%] Built target gpick-common
[ 13%] Built target gpick-lua
[ 13%] Built target gpick-parser
[ 13%] Built target gpick-color
[ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Map.cpp.o
[ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Variable.cpp.o
[ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Xml.cpp.o
[ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Binary.cpp.o
[ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Types.cpp.o
In file included from include/boost/endian/detail/endian_reverse.hpp:12,
                 from include/boost/endian/conversion.hpp:11,
                 from /build/source/source/dynv/Types.cpp:23:
include/boost/endian/conversion.hpp: In instantiation of 'constexpr EndianReversible boost::endian::conditional_reverse(EndianReversible) [with order From = boost::endian::order::little; order To = boost::endian::order::little; EndianReversible = float]':
include/boost/endian/conversion.hpp:166:76:   required from 'constexpr EndianReversible boost::endian::native_to_little(EndianReversible) [with EndianReversible = float]'
/build/source/source/dynv/Types.cpp:124:41:   required from here
  124 |         value = boost::endian::native_to_little(value);
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
include/boost/endian/conversion.hpp:190:5: error: static assertion failed: std::is_class<EndianReversible>::value || detail::is_endian_reversible<EndianReversible>::value
include/boost/endian/conversion.hpp:190:5: note: '(((bool)std::integral_constant<bool, false>::value) || ((bool)std::integral_constant<bool, false>::value))' evaluates to false
make[2]: *** [CMakeFiles/gpick-dynv.dir/build.make:104: CMakeFiles/gpick-dynv.dir/source/dynv/Types.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:181: CMakeFiles/gpick-dynv.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/gz4b05jlxc4xjf9c51gv5vdwk5x57vpb-gpick-0.3.drv' failed with exit code 2;
       last 25 log lines:
       > [ 12%] Built target gpick-math
       > [ 13%] Building CXX object CMakeFiles/gpick-color.dir/source/Color.cpp.o
       > [ 13%] Built target gpick-common
       > [ 13%] Built target gpick-lua
       > [ 13%] Built target gpick-parser
       > [ 13%] Built target gpick-color
       > [ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Map.cpp.o
       > [ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Variable.cpp.o
       > [ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Xml.cpp.o
       > [ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Binary.cpp.o
       > [ 17%] Building CXX object CMakeFiles/gpick-dynv.dir/source/dynv/Types.cpp.o
       > In file included from include/boost/endian/detail/endian_reverse.hpp:12,
       >                  from include/boost/endian/conversion.hpp:11,
       >                  from /build/source/source/dynv/Types.cpp:23:
       > include/boost/endian/conversion.hpp: In instantiation of 'constexpr EndianReversible boost::endian::conditional_reverse(EndianReversible) [with order From = boost::endian::order::little; order To = boost::endian::order::little; EndianReversible = float]':
       > include/boost/endian/conversion.hpp:166:76:   required from 'constexpr EndianReversible boost::endian::native_to_little(EndianReversible) [with EndianReversible = float]'
       > /build/source/source/dynv/Types.cpp:124:41:   required from here
       >   124 |         value = boost::endian::native_to_little(value);
       >       |                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
       > include/boost/endian/conversion.hpp:190:5: error: static assertion failed: std::is_class<EndianReversible>::value || detail::is_endian_reversible<EndianReversible>::value
       > include/boost/endian/conversion.hpp:190:5: note: '(((bool)std::integral_constant<bool, false>::value) || ((bool)std::integral_constant<bool, false>::value))' evaluates to false
       > make[2]: *** [CMakeFiles/gpick-dynv.dir/build.make:104: CMakeFiles/gpick-dynv.dir/source/dynv/Types.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:181: CMakeFiles/gpick-dynv.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7-xanmod1, NixOS, 25.05 (Warbler), 25.05beta733374.8f3e1f807051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos, nur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@VergeDX

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371830
