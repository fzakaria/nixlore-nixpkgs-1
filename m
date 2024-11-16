From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: digikam with cuda support enabled
Date: Sat, 16 Nov 2024 17:54:13 +0000
Message-ID: <356525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356525
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable cuda support via `nixpkgs.cudaSupport`
2.  build *digikam*

## Build log

Build Log
```
> Building NixOS configuration
Using saved setting for 'extra-substituters = https://nix-community.cachix.org https://nix-gaming.cachix.org' from ~/.local/share/nix/trusted-settings.json.
Using saved setting for 'extra-trusted-public-keys = nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs= nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4=' from ~/.local/share/nix/trusted-settings.json.
these 12 derivations will be built:
  /nix/store/hij8dy3b6vjf4bckzn9f4x5z090l04ps-digikam-8.4.0.drv
  /nix/store/vmhxmk4xid9s92xk53sgykqarcn9hc5s-home-manager-path.drv
  /nix/store/g3j50is8d1yl8xjjbvgy2fs2klfikcs6-hm_fontconfigconf.d10hmfonts.conf.drv
  /nix/store/9r8jxca6ndrry4dw2w4qkcrd9wff9asg-agenix-home-manager-mount-secrets.drv
  /nix/store/hv2kwbb2bl496jcf8ibhf65sv01bwxrn-agenix.service.drv
  /nix/store/j8bqhyy9rlsj60lzzajhzqnv5gg5k9nw-home-manager-files.drv
  /nix/store/vwds36zxm99kpbc2whnv1za9x6dl1iz2-home-manager-generation.drv
  /nix/store/i27rhy4smfrya6s8hbykwvl28rdhxc3v-unit-home-manager-novaviper.service.drv
  /nix/store/360gkkikmfinp2mlcbccbw8brz5ax47j-system-units.drv
  /nix/store/8bzqbmzqyzh1s0cr3v2r9d6icbigzp0j-user-environment.drv
  /nix/store/n7a6wy4dqjh7dza2cp66bzbirmz2h81m-etc.drv
  /nix/store/0bzjjack7fqpl6prxyg3jwaql8vllahd-nixos-system-ryzennova-24.11.20241111.3f42f0b.drv
these 59 paths will be fetched (92.14 MiB download, 465.26 MiB unpacked):
  /nix/store/lnqkhrrlfqm8jbpvqf8am1271c876cmn-a8b49ed8df676cae0f48b3369831edde2b74903e.patch
  /nix/store/817ik7ws157gdkv827v0fvvpii83hkvw-autopano-sift-C-2.5.1
  /nix/store/j1fmiin9cgcr45lnr2xbpfg0izca5zs7-djvulibre-3.5.28-bin
  /nix/store/bgpgxwwcqwy9dwvsm751g0nijm4r5xmr-djvulibre-3.5.28-dev
  /nix/store/6nwl477nq2m2fbgn8zcm3xsaab6jf21f-enblend-enfuse-unstable-2022-03-06
  /nix/store/m0ldka5y7sh4j01x1k99515rc7zpwcfc-ffmpeg-7.1
  /nix/store/zcbf5d79fdqbg26y8q186x60pqlc4ij6-ffmpeg-7.1-bin
  /nix/store/h0j33vqdmai1jvzlb89ilnkf5vqzn0zn-ffmpeg-7.1-dev
  /nix/store/yad519r64n37pwnwsd0z64qkd1b3l66b-file-5.45-dev
  /nix/store/rw9d714wkx00dnxcissdc7nn0ivj8nmh-flann-1.9.1
  /nix/store/1c64fjmz4pcfql1hp8y99rpfn9w9br62-hugin-2023.0.0
  /nix/store/7kpvk15vxpwswi4cnpqb7hrbnyhmm80i-imagemagick-7.1.1-39-dev
  /nix/store/89zfppr0c5271wy5yz3bcc8035myad8x-imagemagick-7.1.1-39-doc
  /nix/store/rgx7sq04asvh827dlp9lzs528gpvdsa3-jasper-4.2.4
  /nix/store/5aha9lmca3x3fwwi7gpswsmv409xdqv4-jasper-4.2.4-dev
  /nix/store/s1m87rar19r0dd2gfh8jydqv3vmi9bk1-jsoncpp-1.9.6-dev
  /nix/store/wlfj5i6i4fbfmypv3wc90j7ry5kswcra-kcalendarcore-6.8.0-dev
  /nix/store/qhrnm8zfrwh2h7c33rvfawmv9fcg4pci-kconfigwidgets-6.8.0-dev
  /nix/store/al5531xcrszpqalaqrszahza2ljs9y0g-kfilemetadata-6.8.0-dev
  /nix/store/0lh7zcx9pjdb2hjnvbwqgi8h4hpim410-kglobalaccel-6.8.0-dev
  /nix/store/cphp0n05ymia6a2yfwms52gqnpsk2qg9-knotifyconfig-6.8.0-dev
  /nix/store/8x4mgsbgyqf43cga7r4adc2sysmw6c8l-ktextwidgets-6.8.0-dev
  /nix/store/603ncsb9fhnl5pl6v53iirlhd5lw0f9k-kxmlgui-6.8.0-dev
  /nix/store/d8ixsmw9ppaifj884l48zldijmjkknqc-lensfun-0.3.4
  /nix/store/n8z0a2hva5wyvp82cfs1af0548jd5ab7-libXt-1.3.0-dev
  /nix/store/nyacpcnw0hag85ara3a60yl0cd6dmzr9-libevent-2.1.12-dev
  /nix/store/mbjnrnfzi9bni75wgcpwv9gb1ivpx1n7-libevent-2.1.12-openssl
  /nix/store/sf159rwkikn92x410l31yn5944ashmrb-liblqr-1-0.4.2-dev
  /nix/store/xa8hbnh042da0qp5r7ck1dqwi6378gn7-libopus-1.5.2-dev
  /nix/store/d7czlgl7slknykkw0mzbq5jikynncbvc-libpano13-2.9.22
  /nix/store/wg7hj8b5lxsj597dn7m16pkvdbh01b7c-libsrtp-2.6.0-dev
  /nix/store/yap7ald3bqa3p29cvdaf1mjvp7h2iixl-libvpx-1.14.1-dev
  /nix/store/8kl88hkp4sm41sf9h86s5s5wcl3f0ryi-libxkbfile-1.1.3-dev
  /nix/store/a8fzh4d4pf1i5vmfs85r9bzjlfqdcbvz-libxshmfence-1.3.2-dev
  /nix/store/d1hh5c7kz3b3djajclfw25bw6pcdsmcy-lz4-1.10.0
  /nix/store/sj4wz8d69b76khsy7y3ddp759vb1w7ym-lz4-1.10.0-dev
  /nix/store/7hx9ysnagvv78vk1k61xzlf9q0zr0v8q-perl5.40.0-Image-ExifTool-12.84
  /nix/store/n4865ip986ymcsiwblm5ff89ybln9nw1-pipewire-1.2.5-dev
  /nix/store/ga06nly2xj4cnnhvrbpsxi2mfrscqbbj-poppler-qt6-24.02.0-dev
  /nix/store/940wmc1p2ls2dyrk2awg2mdxz7kvi0f1-pulseaudio-17.0-dev
  /nix/store/8v2qxyf88059fx8dwzvl7gz00fw4541p-python3-3.12.7-env
  /nix/store/bvj99wddzbxdhgj9l4ddbzaykmp3mi6j-qt5compat-6.8.0-dev
  /nix/store/lfdjs6gr2q70vn846cga0xk9sa552xjy-qtnetworkauth-6.8.0-dev
  /nix/store/f2v3xa0xir426a3hnaagxs5z49w03200-qtpositioning-6.8.0-dev
  /nix/store/czns4w3q40ijkdhadqpafxp79l429iiz-qtscxml-6.8.0
  /nix/store/bdjv8l6h03f8lva9baz2bz7gd5gjm8dp-qtscxml-6.8.0-dev
  /nix/store/av3ad1pz7ps6zds9k7gl5ss3mkhqrmj5-qtserialport-6.8.0-dev
  /nix/store/49v3kb26grvx7ya45ibvp4lnmy3b7d1d-qtwayland-6.8.0-dev
  /nix/store/ncl2b3yig8v8xmhvqwja6f5f8d7hshml-qtwebchannel-6.8.0-dev
  /nix/store/b1fq3hvciy1f3xs13hxj1rqcajkwjkrr-qtwebengine-6.8.0-dev
  /nix/store/d0cavasjf2q3j3y638mz4l8c39y0i5hz-qtwebsockets-6.8.0-dev
  /nix/store/85h41j1ci2lid0m5rq0sn4lfbsg2mdyx-snappy-1.2.1-dev
  /nix/store/zi1w0ab7bmg1dhdzqqzij6giaicih72g-sonnet-6.8.0-dev
  /nix/store/hic6d6jj3na7i3898d7dl55vh375d3p9-source
  /nix/store/b8zyijgrikqz89j1zyz6bjnx0grnk637-threadweaver-6.8.0-dev
  /nix/store/klk7pffmp44v60z57a5rasxvy423xy1g-vigra-unstable-2022-01-11
  /nix/store/4bw5jdy220hljn4h197sks0xph3jzls1-wrap-qt6-apps-hook
  /nix/store/jccws79g1q21nmkl4p64zqri88lza1r4-wxwidgets-3.2.6
  /nix/store/hf6b7qxj7biaqpbsgs2p58bk0v0w1n3s-x265-3.6-dev
copying path '/nix/store/lnqkhrrlfqm8jbpvqf8am1271c876cmn-a8b49ed8df676cae0f48b3369831edde2b74903e.patch' from 'https://cache.nixos.org'
copying path '/nix/store/hic6d6jj3na7i3898d7dl55vh375d3p9-source' from 'https://cache.nixos.org'
copying path '/nix/store/89zfppr0c5271wy5yz3bcc8035myad8x-imagemagick-7.1.1-39-doc' from 'https://cache.nixos.org'
copying path '/nix/store/m0ldka5y7sh4j01x1k99515rc7zpwcfc-ffmpeg-7.1' from 'https://cache.nixos.org'
copying path '/nix/store/wlfj5i6i4fbfmypv3wc90j7ry5kswcra-kcalendarcore-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/d8ixsmw9ppaifj884l48zldijmjkknqc-lensfun-0.3.4' from 'https://cache.nixos.org'
copying path '/nix/store/sf159rwkikn92x410l31yn5944ashmrb-liblqr-1-0.4.2-dev' from 'https://cache.nixos.org'
copying path '/nix/store/7hx9ysnagvv78vk1k61xzlf9q0zr0v8q-perl5.40.0-Image-ExifTool-12.84' from 'https://cache.nixos.org'
copying path '/nix/store/bvj99wddzbxdhgj9l4ddbzaykmp3mi6j-qt5compat-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/lfdjs6gr2q70vn846cga0xk9sa552xjy-qtnetworkauth-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/49v3kb26grvx7ya45ibvp4lnmy3b7d1d-qtwayland-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/zi1w0ab7bmg1dhdzqqzij6giaicih72g-sonnet-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/b8zyijgrikqz89j1zyz6bjnx0grnk637-threadweaver-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/4bw5jdy220hljn4h197sks0xph3jzls1-wrap-qt6-apps-hook' from 'https://cache.nixos.org'
copying path '/nix/store/hf6b7qxj7biaqpbsgs2p58bk0v0w1n3s-x265-3.6-dev' from 'https://cache.nixos.org'
copying path '/nix/store/yad519r64n37pwnwsd0z64qkd1b3l66b-file-5.45-dev' from 'https://cache.nixos.org'
agenix-home-manager-mount-secrets> building '/nix/store/9r8jxca6ndrry4dw2w4qkcrd9wff9asg-agenix-home-manager-mount-secrets.drv'
copying path '/nix/store/j1fmiin9cgcr45lnr2xbpfg0izca5zs7-djvulibre-3.5.28-bin' from 'https://cache.nixos.org'
copying path '/nix/store/zcbf5d79fdqbg26y8q186x60pqlc4ij6-ffmpeg-7.1-bin' from 'https://cache.nixos.org'
copying path '/nix/store/rgx7sq04asvh827dlp9lzs528gpvdsa3-jasper-4.2.4' from 'https://cache.nixos.org'
copying path '/nix/store/s1m87rar19r0dd2gfh8jydqv3vmi9bk1-jsoncpp-1.9.6-dev' from 'https://cache.nixos.org'
copying path '/nix/store/qhrnm8zfrwh2h7c33rvfawmv9fcg4pci-kconfigwidgets-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/0lh7zcx9pjdb2hjnvbwqgi8h4hpim410-kglobalaccel-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/n8z0a2hva5wyvp82cfs1af0548jd5ab7-libXt-1.3.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/mbjnrnfzi9bni75wgcpwv9gb1ivpx1n7-libevent-2.1.12-openssl' from 'https://cache.nixos.org'
copying path '/nix/store/xa8hbnh042da0qp5r7ck1dqwi6378gn7-libopus-1.5.2-dev' from 'https://cache.nixos.org'
copying path '/nix/store/d7czlgl7slknykkw0mzbq5jikynncbvc-libpano13-2.9.22' from 'https://cache.nixos.org'
copying path '/nix/store/wg7hj8b5lxsj597dn7m16pkvdbh01b7c-libsrtp-2.6.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/8x4mgsbgyqf43cga7r4adc2sysmw6c8l-ktextwidgets-6.8.0-dev' from 'https://cache.nixos.org'
agenix.service> building '/nix/store/hv2kwbb2bl496jcf8ibhf65sv01bwxrn-agenix.service.drv'
copying path '/nix/store/yap7ald3bqa3p29cvdaf1mjvp7h2iixl-libvpx-1.14.1-dev' from 'https://cache.nixos.org'
copying path '/nix/store/8kl88hkp4sm41sf9h86s5s5wcl3f0ryi-libxkbfile-1.1.3-dev' from 'https://cache.nixos.org'
copying path '/nix/store/a8fzh4d4pf1i5vmfs85r9bzjlfqdcbvz-libxshmfence-1.3.2-dev' from 'https://cache.nixos.org'
copying path '/nix/store/d1hh5c7kz3b3djajclfw25bw6pcdsmcy-lz4-1.10.0' from 'https://cache.nixos.org'
copying path '/nix/store/n4865ip986ymcsiwblm5ff89ybln9nw1-pipewire-1.2.5-dev' from 'https://cache.nixos.org'
copying path '/nix/store/ga06nly2xj4cnnhvrbpsxi2mfrscqbbj-poppler-qt6-24.02.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/940wmc1p2ls2dyrk2awg2mdxz7kvi0f1-pulseaudio-17.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/8v2qxyf88059fx8dwzvl7gz00fw4541p-python3-3.12.7-env' from 'https://cache.nixos.org'
copying path '/nix/store/czns4w3q40ijkdhadqpafxp79l429iiz-qtscxml-6.8.0' from 'https://cache.nixos.org'
copying path '/nix/store/5aha9lmca3x3fwwi7gpswsmv409xdqv4-jasper-4.2.4-dev' from 'https://cache.nixos.org'
copying path '/nix/store/603ncsb9fhnl5pl6v53iirlhd5lw0f9k-kxmlgui-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/nyacpcnw0hag85ara3a60yl0cd6dmzr9-libevent-2.1.12-dev' from 'https://cache.nixos.org'
copying path '/nix/store/av3ad1pz7ps6zds9k7gl5ss3mkhqrmj5-qtserialport-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/d0cavasjf2q3j3y638mz4l8c39y0i5hz-qtwebsockets-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/85h41j1ci2lid0m5rq0sn4lfbsg2mdyx-snappy-1.2.1-dev' from 'https://cache.nixos.org'
copying path '/nix/store/klk7pffmp44v60z57a5rasxvy423xy1g-vigra-unstable-2022-01-11' from 'https://cache.nixos.org'
copying path '/nix/store/f2v3xa0xir426a3hnaagxs5z49w03200-qtpositioning-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/cphp0n05ymia6a2yfwms52gqnpsk2qg9-knotifyconfig-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/ncl2b3yig8v8xmhvqwja6f5f8d7hshml-qtwebchannel-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/h0j33vqdmai1jvzlb89ilnkf5vqzn0zn-ffmpeg-7.1-dev' from 'https://cache.nixos.org'
copying path '/nix/store/jccws79g1q21nmkl4p64zqri88lza1r4-wxwidgets-3.2.6' from 'https://cache.nixos.org'
copying path '/nix/store/sj4wz8d69b76khsy7y3ddp759vb1w7ym-lz4-1.10.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/bgpgxwwcqwy9dwvsm751g0nijm4r5xmr-djvulibre-3.5.28-dev' from 'https://cache.nixos.org'
copying path '/nix/store/al5531xcrszpqalaqrszahza2ljs9y0g-kfilemetadata-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/817ik7ws157gdkv827v0fvvpii83hkvw-autopano-sift-C-2.5.1' from 'https://cache.nixos.org'
copying path '/nix/store/rw9d714wkx00dnxcissdc7nn0ivj8nmh-flann-1.9.1' from 'https://cache.nixos.org'
copying path '/nix/store/b1fq3hvciy1f3xs13hxj1rqcajkwjkrr-qtwebengine-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/bdjv8l6h03f8lva9baz2bz7gd5gjm8dp-qtscxml-6.8.0-dev' from 'https://cache.nixos.org'
copying path '/nix/store/6nwl477nq2m2fbgn8zcm3xsaab6jf21f-enblend-enfuse-unstable-2022-03-06' from 'https://cache.nixos.org'
copying path '/nix/store/7kpvk15vxpwswi4cnpqb7hrbnyhmm80i-imagemagick-7.1.1-39-dev' from 'https://cache.nixos.org'
copying path '/nix/store/1c64fjmz4pcfql1hp8y99rpfn9w9br62-hugin-2023.0.0' from 'https://cache.nixos.org'
digikam> building '/nix/store/hij8dy3b6vjf4bckzn9f4x5z090l04ps-digikam-8.4.0.drv'
digikam> Running phase: qtPreHook
digikam> Running phase: unpackPhase
digikam> unpacking source archive /nix/store/hic6d6jj3na7i3898d7dl55vh375d3p9-source
digikam> source root is source
digikam> Running phase: patchPhase
digikam> applying patch /nix/store/5x7qirfsfs9jpibrj97wd3z6dkk4vs73-disable-tests-download.patch
digikam> patching file CMakeLists.txt
digikam> applying patch /nix/store/lnqkhrrlfqm8jbpvqf8am1271c876cmn-a8b49ed8df676cae0f48b3369831edde2b74903e.patch
digikam> patching file core/libs/database/coredb/coredburl.cpp
digikam> Running phase: updateAutotoolsGnuConfigScriptsPhase
digikam> Running phase: configurePhase
digikam> fixing cmake files...
digikam> cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/doc/digikam -DCMAKE_INSTALL_INFODIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0 -DBUILD_WITH_QT6:BOOL=TRUE -DENABLE_KFILEMETADATASUPPORT:BOOL=TRUE -DENABLE_MEDIAPLAYER:BOOL=TRUE -DENABLE_APPSTYLES:BOOL=TRUE -DKDE_INSTALL_EXECROOTDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0 -DKDE_INSTALL_BINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share -DKDE_INSTALL_DATADIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/appdata -DKDE_INSTALL_QTQCHDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/systemd/user -DKDE_INSTALL_EXECROOTDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0 -DKDE_INSTALL_BINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/bin -DKDE_INSTALL_SBINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/sbin -DKDE_INSTALL_LIBDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/cmake -DKDE_INSTALL_QTPLUGINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/qt-6/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/qt-6/plugins -DKDE_INSTALL_QMLDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/qt-6/qml -DKDE_INSTALL_INCLUDEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_SHAREDSTATEDIR=/com -DKDE_INSTALL_DATAROOTDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share -DKDE_INSTALL_DATADIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/kconf_update -DKDE_INSTALL_KAPPTEMPLATESDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/kdevappwizard/templates -DKDE_INSTALL_KFILETEMPLATESDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/kdevfiletemplates/templates -DKDE_INSTALL_KXMLGUIDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/kxmlgui5 -DKDE_INSTALL_KNOTIFYRCDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/knotifications6 -DKDE_INSTALL_ICONDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/appdata -DKDE_INSTALL_QTQCHDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/doc/qch -DKDE_INSTALL_QCHDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/doc/qch -DKDE_INSTALL_MANDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/man -DKDE_INSTALL_INFODIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/etc -DKDE_INSTALL_CONFDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/etc/xdg/autostart -DKDE_INSTALL_LOGGINGCATEGORIESDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/qlogging-categories6 -DKDE_INSTALL_SYSTEMDUNITDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/lib/systemd -DKDE_INSTALL_SYSTEMDUSERUNITDIR=/nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0/share/systemd/user
digikam> -- CMake version: 3.30.4
digikam> -- The CXX compiler identification is GNU 13.3.0
digikam> -- The C compiler identification is GNU 13.3.0
digikam> -- Detecting CXX compiler ABI info
digikam> -- Detecting CXX compiler ABI info - done
digikam> -- Check for working CXX compiler: /nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/bin/g++ - skipped
digikam> -- Detecting CXX compile features
digikam> -- Detecting CXX compile features - done
digikam> -- Detecting C compiler ABI info
digikam> -- Detecting C compiler ABI info - done
digikam> -- Check for working C compiler: /nix/store/hgw57m0jh2w10jsv8x86ng267pm5sla8-gcc-wrapper-13.3.0/bin/gcc - skipped
digikam> -- Detecting C compile features
digikam> -- Detecting C compile features - done
digikam> -- ----------------------------------------------------------------------------------
digikam> -- Starting CMake configuration for digikam
digikam> --
digikam> -- Target Build Type: Release
digikam> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
digikam> -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
digikam> -- Found Threads: TRUE
digikam> -- Performing Test HAVE_STDATOMIC
digikam> -- Performing Test HAVE_STDATOMIC - Success
digikam> -- Found WrapAtomic: TRUE
digikam> -- Suitable Qt6 >= 6.4.0 detected: '6.8.0'.
digikam> Installing in /nix/store/q93j5968jfiiz52ia5gq3471j54vm67p-digikam-8.4.0. Run /build/source/build/prefix.sh to set the environment for digikam.
digikam> -- Looking for __GLIBC__
digikam> -- Looking for __GLIBC__ - found
digikam> -- Performing Test _OFFT_IS_64BIT
digikam> -- Performing Test _OFFT_IS_64BIT - Success
digikam> -- Performing Test HAVE_DATE_TIME
digikam> -- Performing Test HAVE_DATE_TIME - Success
digikam> -- ----------------------------------------------------------------------------------
digikam> -- Top level compilation configuration for digikam
digikam> --
digikam> -- digikam will be compiled....................... YES
digikam> -- Translations will be compiled.................. YES
digikam> -- Tests code will be compiled.................... NO
digikam> -- ----------------------------------------------------------------------------------
digikam> -- Check dependencies for digikam version 8.4.0
digikam> --
digikam> -- Found OpenGL: /nix/store/hinb0m8if8ic0dgm4h6dr2x3yk1f0qcr-libglvnd-1.7.0/lib/libOpenGL.so
digikam> -- Found WrapOpenGL: TRUE
digikam> -- Found XKB: /nix/store/plc649w1wgw59ag1x20j5xacf32li398-libxkbcommon-1.7.0/lib/libxkbcommon.so (found suitable version "1.7.0", minimum required is "0.5.0")
digikam> -- Found WrapVulkanHeaders: /nix/store/l8khs1jbgr61fc58798199vikgcmac2w-vulkan-headers-1.3.296.0/include
digikam> -- Found Cups: /nix/store/ivbsicn5yzqqhvr64x9d88l8dz4m6n76-cups-2.4.11-lib/lib/libcups.so (found version "2.4.11")
digikam> -- Found KF6XmlGui: /nix/store/603ncsb9fhnl5pl6v53iirlhd5lw0f9k-kxmlgui-6.8.0-dev/lib/cmake/KF6XmlGui/KF6XmlGuiConfig.cmake (found version "6.8.0")
digikam> -- Found KF6CoreAddons: /nix/store/m23igc5x8blgsdjm8rw9lyvvaznn700j-kcoreaddons-6.8.0-dev/lib/cmake/KF6CoreAddons/KF6CoreAddonsConfig.cmake (found version "6.8.0")
digikam> -- Found KF6Config: /nix/store/kirva8zjj3q7a6mmlqbx0j2i6x3xbikw-kconfig-6.8.0-dev/lib/cmake/KF6Config/KF6ConfigConfig.cmake (found version "6.8.0")
digikam> -- Found KF6Service: /nix/store/svxzry0j9nnq378n0siw596fx2b9fvs1-kservice-6.8.0-dev/lib/cmake/KF6Service/KF6ServiceConfig.cmake (found version "6.8.0")
digikam> -- Found X11: /nix/store/dx8n1ab4h1gvzn17kpbyizgjr8hnsmf1-xorgproto-2024.1/include
digikam> -- Looking for XOpenDisplay in /nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib/libX11.so;/nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6/lib/libXext.so
digikam> -- Looking for XOpenDisplay in /nix/store/8nbr24sqvsvsfrb5d2nci1ylppjnrwr2-libX11-1.8.10/lib/libX11.so;/nix/store/d7fhpn9bhzcn521clna2wffmq3ww21zs-libXext-1.3.6/lib/libXext.so - found
digikam> -- Looking for gethostbyname
digikam> -- Looking for gethostbyname - found
digikam> -- Looking for connect
digikam> -- Looking for connect - found
digikam> -- Looking for remove
digikam> -- Looking for remove - found
digikam> -- Looking for shmat
digikam> -- Looking for shmat - found
digikam> -- Looking for IceConnectionNumber in ICE
digikam> -- Looking for IceConnectionNumber in ICE - found
digikam> -- Found KF6WindowSystem: /nix/store/jg6gax8nfgf1k6f3yw39qavpk56sd0q4-kwindowsystem-6.8.0-dev/lib/cmake/KF6WindowSystem/KF6WindowSystemConfig.cmake (found version "6.8.0")
digikam> -- Found KF6Solid: /nix/store/50a18i65m0p8id26mcfjhhbd9v3gymkh-solid-6.8.0-dev/lib/cmake/KF6Solid/KF6SolidConfig.cmake (found version "6.8.0")
digikam> -- Found Gettext: /nix/store/rv0w5c2wp24a2s7yfhqqk7w23k2j90kx-gettext-0.21.1/bin/msgmerge (found version "0.21.1")
digikam> -- Found KF6I18n: /nix/store/cc8x738ajiz2gk5n46jmssnp9j0s0pkq-ki18n-6.8.0-dev/lib/cmake/KF6I18n/KF6I18nConfig.cmake (found version "6.8.0")
digikam> -- Found KF6: success (found suitable version "6.8.0", minimum required is "5.95.0") found components: XmlGui CoreAddons Config Service WindowSystem Solid I18n
digikam> -- Found KF6KIO: /nix/store/qw4fhqidk9lx0ky07wl33i0pbzn5nl85-kio-6.8.0-dev/lib/cmake/KF6KIO/KF6KIOConfig.cmake (found version "6.8.0")
digikam> -- Found KF6IconThemes: /nix/store/k709ywssjy46ixxkhqspx73vlhl71z2j-kiconthemes-6.8.0-dev/lib/cmake/KF6IconThemes/KF6IconThemesConfig.cmake (found version "6.8.0")
digikam> -- Found KF6ThreadWeaver: /nix/store/b8zyijgrikqz89j1zyz6bjnx0grnk637-threadweaver-6.8.0-dev/lib/cmake/KF6ThreadWeaver/KF6ThreadWeaverConfig.cmake (found version "6.8.0")
digikam> -- Found KF6NotifyConfig: /nix/store/cphp0n05ymia6a2yfwms52gqnpsk2qg9-knotifyconfig-6.8.0-dev/lib/cmake/KF6NotifyConfig/KF6NotifyConfigConfig.cmake (found version "6.8.0")
digikam> -- Found KF6Notifications: /nix/store/c84qga96pgfyk91bl7xh0b64kmb3rgxb-knotifications-6.8.0-dev/lib/cmake/KF6Notifications/KF6NotificationsConfig.cmake (found version "6.8.0")
digikam> -- Found KF6Sonnet: /nix/store/zi1w0ab7bmg1dhdzqqzij6giaicih72g-sonnet-6.8.0-dev/lib/cmake/KF6Sonnet/KF6SonnetConfig.cmake (found version "6.8.0")
digikam> -- Found KF6FileMetaData: /nix/store/al5531xcrszpqalaqrszahza2ljs9y0g-kfilemetadata-6.8.0-dev/lib/cmake/KF6FileMetaData/KF6FileMetaDataConfig.cmake (found version "6.8.0")
digikam> CMake Warning at core/cmake/rules/RulesKDEFramework.cmake:70 (find_package):
digikam>   By not providing "FindKSaneWidgets6.cmake" in CMAKE_MODULE_PATH this
digikam>   project has asked CMake to find a package configuration file provided by
digikam>   "KSaneWidgets6", but CMake did not find one.
digikam>
digikam>   Could not find a package configuration file provided by "KSaneWidgets6"
digikam>   with any of the following names:
digikam>
digikam>     KSaneWidgets6Config.cmake
digikam>     ksanewidgets6-config.cmake
digikam>
digikam>   Add the installation prefix of "KSaneWidgets6" to CMAKE_PREFIX_PATH or set
digikam>   "KSaneWidgets6_DIR" to a directory containing one of the above files.  If
digikam>   "KSaneWidgets6" provides a separate development package or SDK, be sure it
digikam>   has been installed.
digikam> Call Stack (most recent call first):
digikam>   core/CMakeLists.txt:41 (include)
digikam>
digikam>
digikam> -- Found KF6CalendarCore: /nix/store/wlfj5i6i4fbfmypv3wc90j7ry5kswcra-kcalendarcore-6.8.0-dev/lib/cmake/KF6CalendarCore/KF6CalendarCoreConfig.cmake (found version "6.8.0")
digikam> -- KF6::KIOWidgets include dirs: /nix/store/qw4fhqidk9lx0ky07wl33i0pbzn5nl85-kio-6.8.0-dev/include/KF6/KIOWidgets
digikam> -- Found JPEG: /nix/store/d73s0l3nbc9bpl4c8cg9j12bak5n2d5f-libjpeg-turbo-3.0.3/lib/libjpeg.so (found version "62")
digikam> -- Libjpeg version: 62
digikam> -- Using libjpeg sub-directory: libjpeg/62
digikam> -- Looking for LibJpeg Version...
digikam> -- Found TIFF: /nix/store/b9mvbvsns7zk6kssxq2891cjqybvghis-libtiff-4.7.0/lib/libtiff.so (found version "4.7.0")
digikam> -- Found ZLIB: /nix/store/ncjma3lhr1sf6mqaczl9mfhjmp6ix58w-zlib-1.3.1/lib/libz.so (found version "1.3.1")
digikam> -- Found PNG: /nix/store/d497qsaaabx4nqchkrrzvaimad6mp22l-libpng-apng-1.6.43/lib/libpng.so (found version "1.6.43")
digikam> CMake Warning (dev) at core/CMakeLists.txt:52 (find_package):
digikam>   Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
digikam>   --help-policy CMP0167" for policy details.  Use the cmake_policy command to
digikam>   set the policy and suppress this warning.
digikam>
digikam> This warning is for project developers.  Use -Wno-dev to suppress it.
digikam>
digikam> -- Found Boost: /nix/store/114aqq4dqf9skp55pb7bd706szkcdjx7-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found version "1.81.0")
digikam> -- Found PkgConfig: /nix/store/946chn5ja4yrvnnc5izwv792cc57xpy8-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
digikam> -- Checking for module 'lcms2'
digikam> --   Found lcms2, version 2.16
digikam> -- Found lcms version 2.16, /nix/store/8ai72nk8pvdsn4lbw67n0i1rp65ygpdg-lcms2-2.16/lib/liblcms2.so
digikam> -- Found EXPAT: /nix/store/cnmw0v80xbp4ldc79an5kb2p8a3ia6k5-expat-2.6.3/lib/libexpat.so (found version "2.6.3")
digikam> Package libde265 was not found in the pkg-config search path.
digikam> Perhaps you should add the directory containing `libde265.pc'
digikam> to the PKG_CONFIG_PATH environment variable
digikam> Package 'libde265', required by 'libheif', not found
digikam> Package libde265 was not found in the pkg-config search path.
digikam> Perhaps you should add the directory containing `libde265.pc'
digikam> to the PKG_CONFIG_PATH environment variable
digikam> Package 'libde265', required by 'libheif', not found
digikam> Package libde265 was not found in the pkg-config search path.
digikam> Perhaps you should add the directory containing `libde265.pc'
digikam> to the PKG_CONFIG_PATH environment variable
digikam> Package 'libde265', required by 'libheif', not found
digikam> Package libde265 was not found in the pkg-config search path.
digikam> Perhaps you should add the directory containing `libde265.pc'
digikam> to the PKG_CONFIG_PATH environment variable
digikam> Package 'libde265', required by 'libheif', not found
digikam> -- Found Libheif: /nix/store/fw8qbm4ysnch0d3sqypr1nac3k61wlyy-libheif-1.18.2-dev/include
digikam> -- HEIF_FOUND        = TRUE
digikam> -- HEIF_INCLUDE_DIRS = /nix/store/fw8qbm4ysnch0d3sqypr1nac3k61wlyy-libheif-1.18.2-dev/include
digikam> -- HEIF_LIBRARIES    = /nix/store/nfx80nmva00rms2j9vwvv4nasi90mx7j-libheif-1.18.2/lib/libheif.so
digikam> -- HEIF_DEFINITIONS  =
digikam> -- HEIF_VERSION      = 1.18.2
digikam> -- Found Libjxl: /nix/store/lk4jijgkbm1yfawlxwc9m2kgbyjz0548-libjxl-0.11.0-dev/include
digikam> -- JXL_FOUND        = TRUE
digikam> -- JXL_INCLUDE_DIRS = /nix/store/lk4jijgkbm1yfawlxwc9m2kgbyjz0548-libjxl-0.11.0-dev/include
digikam> -- JXL_LIBRARIES    = /nix/store/3g243j0z2cffxj8ah62n1m5k9fq7082j-libjxl-0.11.0/lib/libjxl.so;/nix/store/3g243j0z2cffxj8ah62n1m5k9fq7082j-libjxl-0.11.0/lib/libjxl_threads.so
digikam> -- JXL_DEFINITIONS  =
digikam> -- JXL_VERSION      = 0.11.0
digikam> -- Checking for module 'x265'
digikam> --   Found x265, version 3.6
digikam> -- Found X265: /nix/store/hf6b7qxj7biaqpbsgs2p58bk0v0w1n3s-x265-3.6-dev/include
digikam> -- X265_FOUND        = TRUE
digikam> -- X265_INCLUDE_DIRS = /nix/store/hf6b7qxj7biaqpbsgs2p58bk0v0w1n3s-x265-3.6-dev/include
digikam> -- X265_LIBRARIES    = /nix/store/q4a16pmh437r92mm2bkgym10lxmxyahp-x265-3.6/lib/libx265.so
digikam> -- X265_DEFINITIONS  =
digikam> -- Found LibExiv2: /nix/store/5xw2apvz67za14h9ppd5sha1fg1fbvrc-exiv2-0.28.3-lib/lib/libexiv2.so (found version "0.28.3")
digikam> CMake Warning (dev) at /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package):
digikam>   Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
digikam>   --help-policy CMP0146" for policy details.  Use the cmake_policy command to
digikam>   set the policy and suppress this warning.
digikam>
digikam> Call Stack (most recent call first):
digikam>   /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
digikam>   core/cmake/macros/MacroOpenCV.cmake:27 (find_package)
digikam>   core/cmake/rules/RulesLibOpenCV.cmake:7 (DETECT_OPENCV)
digikam>   core/CMakeLists.txt:77 (include)
digikam> This warning is for project developers.  Use -Wno-dev to suppress it.
digikam>
digikam> CMake Error at /nix/store/irwcgpm8csj7br49jih6kdpqkaqya3vf-cmake-3.30.4/share/cmake-3.30/Modules/FindCUDA.cmake:883 (message):
digikam>   Specify CUDA_TOOLKIT_ROOT_DIR
digikam> Call Stack (most recent call first):
digikam>   /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
digikam>   /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
digikam>   core/cmake/macros/MacroOpenCV.cmake:27 (find_package)
digikam>   core/cmake/rules/RulesLibOpenCV.cmake:7 (DETECT_OPENCV)
digikam>   core/CMakeLists.txt:77 (include)
digikam>
digikam>
digikam> -- Configuring incomplete, errors occurred!
error: builder for '/nix/store/hij8dy3b6vjf4bckzn9f4x5z090l04ps-digikam-8.4.0.drv' failed with exit code 1;
       last 25 log lines:
       > -- X265_DEFINITIONS  =
       > -- Found LibExiv2: /nix/store/5xw2apvz67za14h9ppd5sha1fg1fbvrc-exiv2-0.28.3-lib/lib/libexiv2.so (found version "0.28.3")
       > CMake Warning (dev) at /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package):
       >   Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
       >   --help-policy CMP0146" for policy details.  Use the cmake_policy command to
       >   set the policy and suppress this warning.
       >
       > Call Stack (most recent call first):
       >   /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   core/cmake/macros/MacroOpenCV.cmake:27 (find_package)
       >   core/cmake/rules/RulesLibOpenCV.cmake:7 (DETECT_OPENCV)
       >   core/CMakeLists.txt:77 (include)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       >
       > CMake Error at /nix/store/irwcgpm8csj7br49jih6kdpqkaqya3vf-cmake-3.30.4/share/cmake-3.30/Modules/FindCUDA.cmake:883 (message):
       >   Specify CUDA_TOOLKIT_ROOT_DIR
       > Call Stack (most recent call first):
       >   /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
       >   /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   core/cmake/macros/MacroOpenCV.cmake:27 (find_package)
       >   core/cmake/rules/RulesLibOpenCV.cmake:7 (DETECT_OPENCV)
       >   core/CMakeLists.txt:77 (include)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/hij8dy3b6vjf4bckzn9f4x5z090l04ps-digikam-8.4.0.drv'.
error: 1 dependencies of derivation '/nix/store/vmhxmk4xid9s92xk53sgykqarcn9hc5s-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vwds36zxm99kpbc2whnv1za9x6dl1iz2-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8bzqbmzqyzh1s0cr3v2r9d6icbigzp0j-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n7a6wy4dqjh7dza2cp66bzbirmz2h81m-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0bzjjack7fqpl6prxyg3jwaql8vllahd-nixos-system-ryzennova-24.11.20241111.3f42f0b.drv' failed to build
┏━ 1 Errors:
 ⋮
┃        > This warning is for project developers.  Use -Wno-dev to suppress it.
┃        >
┃        > CMake Error at /nix/store/irwcgpm8csj7br49jih6kdpqkaqya3vf-cmake-3.30.4/share/cmake-3.30/Modules/FindCUDA.cmake:883 (message):
┃        >   Specify CUDA_TOOLKIT_ROOT_DIR
┃        > Call Stack (most recent call first):
┃        >   /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
┃        >   /nix/store/p80hvsgjh74ff51pp2mbs08p44c1asm0-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
┃        >   core/cmake/macros/MacroOpenCV.cmake:27 (find_package)
┃        >   core/cmake/rules/RulesLibOpenCV.cmake:7 (DETECT_OPENCV)
┃        >   core/CMakeLists.txt:77 (include)
┃        >
┃        >
┃        > -- Configuring incomplete, errors occurred!
┃        For full logs, run 'nix log /nix/store/hij8dy3b6vjf4bckzn9f4x5z090l04ps-digikam-8.4.0.drv'.
```
## Additional context

## Metadata
```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.20241111.3f42f0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/aj5384f4ax3fg64zkxrw0b7daka0dxfr-source`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356525
