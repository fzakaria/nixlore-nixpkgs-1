From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove unused rec expressions
Date: Thu, 13 Mar 2025 19:46:23 +0000
Message-ID: <389623.patch.e6fe6f4b7ccc@nixpkgs.nixlore.dev>
In-Reply-To: <389623@nixpkgs.nixlore.dev>
References: <389623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389623/commits/e6fe6f4b7ccc74e0a3d2a0eccabd527c7b12b2fd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accelergy/package.nix                       | 2 +-
 pkgs/by-name/ac/acltoolkit/package.nix                      | 2 +-
 pkgs/by-name/ad/adcskiller/package.nix                      | 2 +-
 pkgs/by-name/ad/adslib/package.nix                          | 2 +-
 pkgs/by-name/al/alephone-apotheosis-x/package.nix           | 2 +-
 pkgs/by-name/al/alephone-eternal/package.nix                | 2 +-
 pkgs/by-name/al/alephone-evil/package.nix                   | 2 +-
 pkgs/by-name/al/alephone-pathways-into-darkness/package.nix | 2 +-
 pkgs/by-name/al/alephone-pheonix/package.nix                | 2 +-
 pkgs/by-name/al/alephone-red/package.nix                    | 2 +-
 pkgs/by-name/al/alephone-rubicon-x/package.nix              | 2 +-
 pkgs/by-name/al/alephone-yuge/package.nix                   | 2 +-
 pkgs/by-name/al/alliance/package.nix                        | 2 +-
 pkgs/by-name/al/alps/package.nix                            | 2 +-
 pkgs/by-name/al/alt-ergo/package.nix                        | 2 +-
 pkgs/by-name/al/althttpd/package.nix                        | 2 +-
 pkgs/by-name/al/alure2/package.nix                          | 2 +-
 pkgs/by-name/am/ams/package.nix                             | 2 +-
 pkgs/by-name/an/ananicy/package.nix                         | 2 +-
 pkgs/by-name/an/andagii/package.nix                         | 2 +-
 pkgs/by-name/an/anuko-time-tracker/package.nix              | 2 +-
 pkgs/by-name/an/anyk/package.nix                            | 2 +-
 pkgs/by-name/an/anytone-emu/package.nix                     | 2 +-
 pkgs/by-name/ap/apache-airflow/python-package.nix           | 2 +-
 pkgs/by-name/ap/apftool-rs/package.nix                      | 2 +-
 pkgs/by-name/ap/apg/package.nix                             | 2 +-
 pkgs/by-name/ap/apple-cursor/package.nix                    | 2 +-
 pkgs/by-name/ap/apt-dater/package.nix                       | 2 +-
 pkgs/by-name/ar/arcan/wrapper.nix                           | 2 +-
 pkgs/by-name/ar/argo-workflows/package.nix                  | 2 +-
 pkgs/by-name/ar/armbian-firmware/package.nix                | 2 +-
 pkgs/by-name/ar/arrow-glib/package.nix                      | 2 +-
 pkgs/by-name/ar/artim-dark/package.nix                      | 2 +-
 pkgs/by-name/as/asha-pipewire-sink/package.nix              | 2 +-
 pkgs/by-name/at/atinout/package.nix                         | 2 +-
 pkgs/by-name/au/autospotting/package.nix                    | 2 +-
 pkgs/by-name/av/avdump3/package.nix                         | 2 +-
 pkgs/by-name/aw/aw-watcher-window-wayland/package.nix       | 2 +-
 pkgs/by-name/az/azure-cli/README.md                         | 2 +-
 pkgs/by-name/ba/badlion-client/package.nix                  | 2 +-
 pkgs/by-name/ba/bash-my-aws/package.nix                     | 2 +-
 pkgs/by-name/bc/bc-decaf/package.nix                        | 2 +-
 pkgs/by-name/bd/bdt/package.nix                             | 2 +-
 pkgs/by-name/bf/bfetch/package.nix                          | 2 +-
 pkgs/by-name/bl/blobby/package.nix                          | 2 +-
 pkgs/by-name/bl/bloop/package.nix                           | 2 +-
 pkgs/by-name/bt/btor2tools/package.nix                      | 2 +-
 pkgs/by-name/ca/captive-browser/package.nix                 | 2 +-
 pkgs/by-name/ca/cargo-guppy/package.nix                     | 2 +-
 pkgs/by-name/ca/catamaran/package.nix                       | 2 +-
 pkgs/by-name/cd/cddl/package.nix                            | 2 +-
 pkgs/by-name/ce/certdump/package.nix                        | 2 +-
 pkgs/by-name/ce/certi/package.nix                           | 2 +-
 pkgs/by-name/ce/certsync/package.nix                        | 2 +-
 pkgs/by-name/cg/cgoban/package.nix                          | 2 +-
 pkgs/by-name/ch/cheesecutter/package.nix                    | 2 +-
 pkgs/by-name/ch/chmlib/package.nix                          | 2 +-
 pkgs/by-name/cl/clematis/package.nix                        | 2 +-
 pkgs/by-name/cl/clog-cli/package.nix                        | 2 +-
 pkgs/by-name/cn/cnping/package.nix                          | 2 +-
 pkgs/by-name/co/colemak-dh/package.nix                      | 2 +-
 pkgs/by-name/co/convchain/package.nix                       | 2 +-
 pkgs/by-name/co/cooper-hewitt/package.nix                   | 2 +-
 pkgs/by-name/cp/cpptoml/package.nix                         | 2 +-
 pkgs/by-name/cr/crackql/package.nix                         | 2 +-
 pkgs/by-name/cu/cudd/package.nix                            | 2 +-
 pkgs/by-name/cu/culvert/package.nix                         | 2 +-
 pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix          | 2 +-
 pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix | 2 +-
 pkgs/by-name/cu/cups-pdf-to-pdf/package.nix                 | 2 +-
 pkgs/by-name/cu/curv/package.nix                            | 2 +-
 pkgs/by-name/cw/cwiid/package.nix                           | 2 +-
 pkgs/by-name/cy/cyclone/package.nix                         | 2 +-
 pkgs/by-name/da/damon/package.nix                           | 2 +-
 pkgs/by-name/da/darkplaces/package.nix                      | 2 +-
 pkgs/by-name/db/dbmonster/package.nix                       | 2 +-
 pkgs/by-name/de/deadpixi-sam-unstable/package.nix           | 2 +-
 pkgs/by-name/de/decoder/package.nix                         | 2 +-
 pkgs/by-name/de/delayarchitect/package.nix                  | 2 +-
 pkgs/by-name/de/devd/package.nix                            | 2 +-
 pkgs/by-name/di/dict-cc-py/package.nix                      | 2 +-
 pkgs/by-name/di/diopser/package.nix                         | 4 ++--
 pkgs/by-name/di/dipc/package.nix                            | 2 +-
 pkgs/by-name/di/diylc/package.nix                           | 2 +-
 pkgs/by-name/dj/djv/package.nix                             | 2 +-
 pkgs/by-name/dl/dlx/package.nix                             | 2 +-
 pkgs/by-name/dn/dnsvalidator/package.nix                    | 2 +-
 pkgs/by-name/do/dolbybcsoftwaredecode/package.nix           | 2 +-
 pkgs/by-name/dr/droidmote/package.nix                       | 2 +-
 pkgs/by-name/dr/drone-runner-exec/package.nix               | 2 +-
 pkgs/by-name/ds/dsd/package.nix                             | 2 +-
 pkgs/by-name/ds/dsf2flac/package.nix                        | 2 +-
 pkgs/by-name/du/dumpnar/package.nix                         | 2 +-
 pkgs/by-name/dw/dwarf2json/package.nix                      | 2 +-
 pkgs/by-name/dy/dydisnix/package.nix                        | 2 +-
 pkgs/by-name/e2/e2tools/package.nix                         | 2 +-
 pkgs/by-name/eb/ebpf-usb/package.nix                        | 2 +-
 pkgs/by-name/el/element-web/package.nix                     | 2 +-
 pkgs/by-name/el/elfx86exts/package.nix                      | 2 +-
 pkgs/by-name/em/em100/package.nix                           | 2 +-
 pkgs/by-name/em/emu2/package.nix                            | 2 +-
 pkgs/by-name/en/enblend-enfuse/package.nix                  | 2 +-
 pkgs/by-name/en/endgame-singularity/package.nix             | 2 +-
 pkgs/by-name/ev/eventlog/package.nix                        | 2 +-
 pkgs/by-name/ex/excalidraw_export/package.nix               | 2 +-
 pkgs/by-name/ex/exe2hex/package.nix                         | 2 +-
 pkgs/by-name/ex/exifprobe/package.nix                       | 2 +-
 pkgs/by-name/fa/fasttext/package.nix                        | 2 +-
 pkgs/by-name/fb/fbpanel/package.nix                         | 2 +-
 pkgs/by-name/fb/fbvnc/package.nix                           | 2 +-
 pkgs/by-name/ff/ffmpegthumbnailer/package.nix               | 2 +-
 pkgs/by-name/ff/ffts/package.nix                            | 2 +-
 pkgs/by-name/fg/fgqcanvas/package.nix                       | 2 +-
 pkgs/by-name/fi/firmware-updater/package.nix                | 2 +-
 pkgs/by-name/fi/fish-irssi/package.nix                      | 2 +-
 pkgs/by-name/fl/flam3/package.nix                           | 2 +-
 pkgs/by-name/fl/flasm/package.nix                           | 2 +-
 pkgs/by-name/fl/fluxboxlauncher/package.nix                 | 2 +-
 pkgs/by-name/fo/focus/package.nix                           | 2 +-
 pkgs/by-name/fo/formatjson5/package.nix                     | 2 +-
 pkgs/by-name/fo/foxtrotgps/package.nix                      | 2 +-
 pkgs/by-name/fp/fparser/package.nix                         | 2 +-
 pkgs/by-name/fr/freeorion/package.nix                       | 2 +-
 pkgs/by-name/fr/frozen/package.nix                          | 2 +-
 pkgs/by-name/fr/frr/clippy-helper.nix                       | 2 +-
 pkgs/by-name/fu/funnelweb/package.nix                       | 2 +-
 pkgs/by-name/fz/fzf-zsh/package.nix                         | 2 +-
 pkgs/by-name/g1/g15daemon/package.nix                       | 2 +-
 pkgs/by-name/g9/g933-utils/package.nix                      | 2 +-
 pkgs/by-name/ga/galah/package.nix                           | 2 +-
 pkgs/by-name/gd/gdevelop/package.nix                        | 2 +-
 pkgs/by-name/gd/gdmap/package.nix                           | 2 +-
 pkgs/by-name/ge/gem/package.nix                             | 2 +-
 pkgs/by-name/ge/gerbera/package.nix                         | 2 +-
 pkgs/by-name/gh/ghstack/package.nix                         | 2 +-
 pkgs/by-name/gi/gifticlib/package.nix                       | 2 +-
 pkgs/by-name/gi/git-annex-utils/package.nix                 | 2 +-
 pkgs/by-name/gi/git-appraise/package.nix                    | 2 +-
 pkgs/by-name/gi/git-wait/package.nix                        | 2 +-
 pkgs/by-name/gi/git2cl/package.nix                          | 2 +-
 pkgs/by-name/gl/gladtex/package.nix                         | 2 +-
 pkgs/by-name/gl/glasskube/package.nix                       | 2 +-
 pkgs/by-name/gm/gmqcc/package.nix                           | 2 +-
 pkgs/by-name/gn/gnomecast/package.nix                       | 2 +-
 pkgs/by-name/gn/gnulib/package.nix                          | 2 +-
 pkgs/by-name/go/go-bare/package.nix                         | 2 +-
 pkgs/by-name/go/go-bindata-assetfs/package.nix              | 2 +-
 pkgs/by-name/go/go-font/package.nix                         | 2 +-
 pkgs/by-name/go/go-landlock/package.nix                     | 2 +-
 pkgs/by-name/go/go-outline/package.nix                      | 2 +-
 pkgs/by-name/go/go-sct/package.nix                          | 2 +-
 pkgs/by-name/go/goconvey/package.nix                        | 2 +-
 pkgs/by-name/go/gohai/package.nix                           | 2 +-
 pkgs/by-name/go/gohufont/package.nix                        | 2 +-
 pkgs/by-name/go/golint/package.nix                          | 2 +-
 pkgs/by-name/go/gollum/package.nix                          | 2 +-
 pkgs/by-name/go/gomacro/package.nix                         | 2 +-
 pkgs/by-name/gr/gradience/package.nix                       | 2 +-
 pkgs/by-name/gr/graphpython/package.nix                     | 2 +-
 pkgs/by-name/gr/graphqlmaker/package.nix                    | 2 +-
 pkgs/by-name/gr/graphqlmap/package.nix                      | 2 +-
 pkgs/by-name/gr/grb/package.nix                             | 2 +-
 pkgs/by-name/gt/gtk-frdp/package.nix                        | 2 +-
 pkgs/by-name/gu/guile-xcb/package.nix                       | 2 +-
 pkgs/by-name/ha/handlr/package.nix                          | 2 +-
 pkgs/by-name/ha/hasmail/package.nix                         | 2 +-
 pkgs/by-name/ha/haste-server/package.nix                    | 2 +-
 pkgs/by-name/he/hekatomb/package.nix                        | 2 +-
 pkgs/by-name/he/hellmaker/package.nix                       | 2 +-
 pkgs/by-name/hf/hfsprogs/package.nix                        | 2 +-
 pkgs/by-name/ho/holehe/package.nix                          | 2 +-
 pkgs/by-name/ho/horcrux/package.nix                         | 2 +-
 pkgs/by-name/ho/horizon-eda/package.nix                     | 2 +-
 pkgs/by-name/ho/hosts-bl/package.nix                        | 2 +-
 pkgs/by-name/ho/hover/package.nix                           | 2 +-
 pkgs/by-name/hp/hping/package.nix                           | 2 +-
 pkgs/by-name/ht/httperf/package.nix                         | 2 +-
 pkgs/by-name/ht/httptunnel/package.nix                      | 2 +-
 pkgs/by-name/ic/icon-lang/package.nix                       | 2 +-
 pkgs/by-name/if/ifm/package.nix                             | 2 +-
 pkgs/by-name/il/ilmbase/package.nix                         | 2 +-
 pkgs/by-name/im/immersed/linux.nix                          | 2 +-
 pkgs/by-name/im/imnodes/package.nix                         | 2 +-
 pkgs/by-name/im/implot/demos/default.nix                    | 2 +-
 pkgs/by-name/in/inav-blackbox-tools/package.nix             | 2 +-
 pkgs/by-name/in/inklingreader/package.nix                   | 2 +-
 pkgs/by-name/in/inormalize/package.nix                      | 2 +-
 pkgs/by-name/io/iodash/package.nix                          | 2 +-
 pkgs/by-name/io/iotools/package.nix                         | 2 +-
 pkgs/by-name/ip/ipfetch/package.nix                         | 2 +-
 pkgs/by-name/ip/ipu6-camera-bins/package.nix                | 2 +-
 pkgs/by-name/it/itm-tools/package.nix                       | 2 +-
 pkgs/by-name/ja/jack_capture/package.nix                    | 2 +-
 pkgs/by-name/ja/java-language-server/package.nix            | 2 +-
 pkgs/by-name/jo/job-security/package.nix                    | 2 +-
 pkgs/by-name/jo/john/package.nix                            | 2 +-
 pkgs/by-name/jo/joomscan/package.nix                        | 2 +-
 pkgs/by-name/jo/josm/package.nix                            | 2 +-
 pkgs/by-name/jo/journaldriver/package.nix                   | 2 +-
 pkgs/by-name/jo/joycond/package.nix                         | 2 +-
 pkgs/by-name/jo/joypixels/package.nix                       | 2 +-
 pkgs/by-name/jp/jpegrescan/package.nix                      | 2 +-
 pkgs/by-name/js/jshon/package.nix                           | 2 +-
 pkgs/by-name/js/jsluice/package.nix                         | 2 +-
 pkgs/by-name/js/jstest-gtk/package.nix                      | 2 +-
 pkgs/by-name/ju/justify/package.nix                         | 2 +-
 pkgs/by-name/ka/kazam/package.nix                           | 2 +-
 pkgs/by-name/kd/kde-gruvbox/package.nix                     | 2 +-
 pkgs/by-name/ke/kepler/package.nix                          | 2 +-
 pkgs/by-name/ke/keyleds/package.nix                         | 2 +-
 pkgs/by-name/ki/kikoplay/qhttpengine.nix                    | 2 +-
 pkgs/by-name/ki/kile-wl/package.nix                         | 2 +-
 pkgs/by-name/ki/kinect-audio-setup/package.nix              | 2 +-
 pkgs/by-name/km/kminion/package.nix                         | 2 +-
 pkgs/by-name/km/kmscon/package.nix                          | 2 +-
 pkgs/by-name/ko/koodousfinder/package.nix                   | 2 +-
 pkgs/by-name/kr/krun/package.nix                            | 2 +-
 pkgs/by-name/l2/l2md/package.nix                            | 2 +-
 pkgs/by-name/la/labwc-gtktheme/package.nix                  | 2 +-
 pkgs/by-name/la/lambda-lisp/package.nix                     | 2 +-
 pkgs/by-name/la/lazpaint/package.nix                        | 2 +-
 pkgs/by-name/le/leanify/package.nix                         | 2 +-
 pkgs/by-name/le/leddy/package.nix                           | 2 +-
 pkgs/by-name/le/lepton/package.nix                          | 2 +-
 pkgs/by-name/le/lexend/package.nix                          | 2 +-
 pkgs/by-name/li/libamplsolver/package.nix                   | 2 +-
 pkgs/by-name/li/libcupsfilters/package.nix                  | 2 +-
 pkgs/by-name/li/libdwarf/common.nix                         | 2 +-
 pkgs/by-name/li/liberation-circuit/package.nix              | 2 +-
 pkgs/by-name/li/libftdi1/package.nix                        | 2 +-
 pkgs/by-name/li/libixp/package.nix                          | 2 +-
 pkgs/by-name/li/libnghttp2_asio/package.nix                 | 2 +-
 pkgs/by-name/li/libopenglrecorder/package.nix               | 2 +-
 pkgs/by-name/li/libraspberrypi/package.nix                  | 2 +-
 pkgs/by-name/li/librclone/package.nix                       | 2 +-
 pkgs/by-name/li/libredirect/package.nix                     | 2 +-
 pkgs/by-name/li/libsegfault/package.nix                     | 2 +-
 pkgs/by-name/li/libsigrokdecode/package.nix                 | 2 +-
 pkgs/by-name/li/libtsm/package.nix                          | 2 +-
 pkgs/by-name/li/libui-ng/package.nix                        | 2 +-
 pkgs/by-name/li/libuvc/package.nix                          | 2 +-
 pkgs/by-name/li/libvdwxc/package.nix                        | 2 +-
 pkgs/by-name/li/libyafaray/package.nix                      | 2 +-
 pkgs/by-name/li/libyuv/package.nix                          | 2 +-
 pkgs/by-name/li/libzra/package.nix                          | 2 +-
 pkgs/by-name/li/lifelines/package.nix                       | 2 +-
 pkgs/by-name/li/lightdm-mobile-greeter/package.nix          | 2 +-
 pkgs/by-name/li/litemdview/package.nix                      | 2 +-
 pkgs/by-name/lo/lovely-injector/package.nix                 | 2 +-
 pkgs/by-name/ls/lsirec/package.nix                          | 2 +-
 pkgs/by-name/ls/lssecret/package.nix                        | 2 +-
 pkgs/by-name/lt/ltrace/package.nix                          | 2 +-
 pkgs/by-name/lu/lukesmithxyz-st/package.nix                 | 2 +-
 pkgs/by-name/lv/lv/package.nix                              | 2 +-
 pkgs/by-name/ma/mac-fdisk/package.nix                       | 2 +-
 pkgs/by-name/ma/manrope/package.nix                         | 2 +-
 pkgs/by-name/ma/marl/package.nix                            | 2 +-
 pkgs/by-name/ma/materia-theme-transparent/package.nix       | 2 +-
 pkgs/by-name/mc/mceinject/package.nix                       | 2 +-
 pkgs/by-name/md/mdbook-cmdrun/package.nix                   | 2 +-
 pkgs/by-name/md/mdbook-man/package.nix                      | 2 +-
 pkgs/by-name/md/mdslides/package.nix                        | 2 +-
 pkgs/by-name/me/memtest86-efi/package.nix                   | 2 +-
 pkgs/by-name/me/meslo-lgs-nf/package.nix                    | 2 +-
 pkgs/by-name/me/metadata/package.nix                        | 2 +-
 pkgs/by-name/me/metapixel/package.nix                       | 2 +-
 pkgs/by-name/mi/mictray/package.nix                         | 2 +-
 pkgs/by-name/mi/miniscript/package.nix                      | 2 +-
 pkgs/by-name/mi/mint-cursor-themes/package.nix              | 2 +-
 pkgs/by-name/mi/mint-l-icons/package.nix                    | 2 +-
 pkgs/by-name/mm/mmark/package.nix                           | 2 +-
 pkgs/by-name/mm/mmh/package.nix                             | 2 +-
 pkgs/by-name/mm/mmsd/package.nix                            | 2 +-
 pkgs/by-name/mn/mni_autoreg/package.nix                     | 2 +-
 pkgs/by-name/mn/mnist/package.nix                           | 2 +-
 pkgs/by-name/mo/mod-arpeggiator-lv2/package.nix             | 2 +-
 pkgs/by-name/mo/modd/package.nix                            | 2 +-
 pkgs/by-name/mo/mojave-gtk-theme/package.nix                | 2 +-
 pkgs/by-name/mo/moka-icon-theme/package.nix                 | 2 +-
 pkgs/by-name/mo/molly-brown/package.nix                     | 2 +-
 pkgs/by-name/mo/mons/package.nix                            | 2 +-
 pkgs/by-name/mo/mooSpace/package.nix                        | 2 +-
 pkgs/by-name/mp/mpfshell/package.nix                        | 2 +-
 pkgs/by-name/mp/mph_2b_damase/package.nix                   | 2 +-
 pkgs/by-name/mr/mrsh/package.nix                            | 2 +-
 pkgs/by-name/ms/msldapdump/package.nix                      | 2 +-
 pkgs/by-name/mt/mtpaint/package.nix                         | 2 +-
 pkgs/by-name/mu/multipart-parser-c/package.nix              | 2 +-
 pkgs/by-name/mu/muonlang/package.nix                        | 2 +-
 pkgs/by-name/mv/mvebu64boot/package.nix                     | 2 +-
 pkgs/by-name/n3/n3/package.nix                              | 2 +-
 pkgs/by-name/nb/nbutools/package.nix                        | 2 +-
 pkgs/by-name/ne/neofetch/package.nix                        | 2 +-
 pkgs/by-name/ne/networking-ts-cxx/package.nix               | 2 +-
 pkgs/by-name/ne/nextpnr/package.nix                         | 2 +-
 pkgs/by-name/ng/ngt/package.nix                             | 2 +-
 pkgs/by-name/ni/nix-binary-cache/package.nix                | 2 +-
 pkgs/by-name/nm/nmap-parse/package.nix                      | 2 +-
 pkgs/by-name/no/notifymuch/package.nix                      | 2 +-
 pkgs/by-name/no/noto-fonts-monochrome-emoji/update.sh       | 2 +-
 pkgs/by-name/np/np2kai/package.nix                          | 2 +-
 pkgs/by-name/nu/numix-gtk-theme/package.nix                 | 2 +-
 pkgs/by-name/nx/nx2elf/package.nix                          | 2 +-
 pkgs/by-name/oc/octoprint/package.nix                       | 4 ++--
 pkgs/by-name/of/offzip/package.nix                          | 2 +-
 pkgs/by-name/og/ogdf/package.nix                            | 2 +-
 pkgs/by-name/og/oguri/package.nix                           | 2 +-
 pkgs/by-name/om/omxplayer/package.nix                       | 2 +-
 pkgs/by-name/on/onagre/package.nix                          | 2 +-
 pkgs/by-name/on/onesixtyone/package.nix                     | 2 +-
 pkgs/by-name/oo/ookla-speedtest/package.nix                 | 2 +-
 pkgs/by-name/oo/ooklaserver/package.nix                     | 2 +-
 pkgs/by-name/op/openclonk/package.nix                       | 2 +-
 pkgs/by-name/op/opencorsairlink/package.nix                 | 2 +-
 pkgs/by-name/op/openscad-lsp/package.nix                    | 2 +-
 pkgs/by-name/op/openzwave/package.nix                       | 2 +-
 pkgs/by-name/or/orz/package.nix                             | 2 +-
 pkgs/by-name/ow/owl/package.nix                             | 2 +-
 pkgs/by-name/ox/oxygenfonts/package.nix                     | 2 +-
 pkgs/by-name/p3/p3x-onenote/package.nix                     | 2 +-
 pkgs/by-name/pa/packetdrill/package.nix                     | 2 +-
 pkgs/by-name/pa/padbuster/package.nix                       | 2 +-
 pkgs/by-name/pa/pam_pgsql/package.nix                       | 2 +-
 pkgs/by-name/pa/pam_ussh/package.nix                        | 2 +-
 pkgs/by-name/pa/paper-icon-theme/package.nix                | 2 +-
 pkgs/by-name/pa/paperview/package.nix                       | 2 +-
 pkgs/by-name/pa/paratype-pt-mono/package.nix                | 2 +-
 pkgs/by-name/pa/paratype-pt-sans/package.nix                | 2 +-
 pkgs/by-name/pa/paratype-pt-serif/package.nix               | 2 +-
 pkgs/by-name/pa/parinfer-rust/package.nix                   | 2 +-
 pkgs/by-name/pa/pass-secret-service/package.nix             | 2 +-
 pkgs/by-name/pa/passmark-performancetest/package.nix        | 2 +-
 pkgs/by-name/pc/pcalc/package.nix                           | 2 +-
 pkgs/by-name/pc/pcimem/package.nix                          | 2 +-
 pkgs/by-name/pd/pdf2odt/package.nix                         | 2 +-
 pkgs/by-name/pe/pell/package.nix                            | 2 +-
 pkgs/by-name/pe/perf_data_converter/package.nix             | 2 +-
 pkgs/by-name/pg/pgmanage/package.nix                        | 2 +-
 pkgs/by-name/ph/photon-rss/package.nix                      | 2 +-
 pkgs/by-name/pi/pianobar/package.nix                        | 2 +-
 pkgs/by-name/pi/picoprobe-udev-rules/package.nix            | 2 +-
 pkgs/by-name/pi/picoscope/package.nix                       | 2 +-
 pkgs/by-name/pi/piglit/package.nix                          | 2 +-
 pkgs/by-name/pi/pim6sd/package.nix                          | 2 +-
 pkgs/by-name/pi/pinball/package.nix                         | 2 +-
 pkgs/by-name/pi/pingus/package.nix                          | 2 +-
 pkgs/by-name/pi/pitch-black/package.nix                     | 2 +-
 pkgs/by-name/pk/pkgsite/package.nix                         | 2 +-
 pkgs/by-name/pl/play-with-mpv/package.nix                   | 2 +-
 pkgs/by-name/pl/plistwatch/package.nix                      | 2 +-
 pkgs/by-name/pl/plujain-ramp/package.nix                    | 2 +-
 pkgs/by-name/pn/pngloss/package.nix                         | 2 +-
 pkgs/by-name/pn/pngout/package.nix                          | 2 +-
 pkgs/by-name/po/pokemon-colorscripts-mac/package.nix        | 2 +-
 pkgs/by-name/po/polenum/package.nix                         | 2 +-
 pkgs/by-name/po/pop-gtk-theme/package.nix                   | 2 +-
 pkgs/by-name/po/portmod/package.nix                         | 2 +-
 pkgs/by-name/po/potreeconverter/package.nix                 | 2 +-
 pkgs/by-name/pp/pprof/package.nix                           | 2 +-
 pkgs/by-name/pr/prelink/package.nix                         | 2 +-
 pkgs/by-name/pr/present-cli/package.nix                     | 2 +-
 pkgs/by-name/pr/professor/package.nix                       | 2 +-
 pkgs/by-name/pr/prometheus-deluge-exporter/package.nix      | 2 +-
 pkgs/by-name/pr/prosody-filer/package.nix                   | 2 +-
 pkgs/by-name/pr/protocol/package.nix                        | 2 +-
 pkgs/by-name/pr/protoscope/package.nix                      | 2 +-
 pkgs/by-name/pt/ptouch-print/package.nix                    | 2 +-
 pkgs/by-name/pu/pup/package.nix                             | 2 +-
 pkgs/by-name/pw/pwnat/package.nix                           | 2 +-
 pkgs/by-name/px/pxz/package.nix                             | 2 +-
 pkgs/by-name/py/pycdc/package.nix                           | 2 +-
 pkgs/by-name/py/python-cosmopolitan/package.nix             | 2 +-
 pkgs/by-name/qe/qemacs/package.nix                          | 2 +-
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix              | 2 +-
 pkgs/by-name/qu/quick-lint-js/package.nix                   | 2 +-
 pkgs/by-name/ra/rapidsvn/package.nix                        | 2 +-
 pkgs/by-name/ra/ratt/package.nix                            | 2 +-
 pkgs/by-name/rc/rconc/package.nix                           | 2 +-
 pkgs/by-name/rd/rdwatool/package.nix                        | 2 +-
 pkgs/by-name/re/re-isearch/package.nix                      | 2 +-
 pkgs/by-name/re/real_time_config_quick_scan/package.nix     | 2 +-
 pkgs/by-name/re/reap/package.nix                            | 2 +-
 pkgs/by-name/re/recastnavigation/package.nix                | 2 +-
 pkgs/by-name/re/reftools/package.nix                        | 2 +-
 pkgs/by-name/re/ren-find/package.nix                        | 2 +-
 pkgs/by-name/re/rep-grep/package.nix                        | 2 +-
 pkgs/by-name/ri/rigsofrods-bin/package.nix                  | 2 +-
 pkgs/by-name/ri/river-bnf/package.nix                       | 2 +-
 pkgs/by-name/rm/rmfuse/package.nix                          | 2 +-
 pkgs/by-name/ro/rofi-menugen/package.nix                    | 2 +-
 pkgs/by-name/ro/rofi-top/package.nix                        | 2 +-
 pkgs/by-name/ro/rolespec/package.nix                        | 2 +-
 pkgs/by-name/ro/rootbar/package.nix                         | 2 +-
 pkgs/by-name/ro/rose-pine-icon-theme/package.nix            | 2 +-
 pkgs/by-name/rp/rpiplay/package.nix                         | 2 +-
 pkgs/by-name/rs/rss-bridge-cli/package.nix                  | 2 +-
 pkgs/by-name/rt/rtkit/package.nix                           | 2 +-
 pkgs/by-name/rt/rtlamr/package.nix                          | 2 +-
 pkgs/by-name/rt/rtorrent/package.nix                        | 2 +-
 pkgs/by-name/ru/runiq/package.nix                           | 2 +-
 pkgs/by-name/sa/salut/package.nix                           | 2 +-
 pkgs/by-name/sa/sarabun-font/package.nix                    | 2 +-
 pkgs/by-name/sb/sblim-sfcc/package.nix                      | 2 +-
 pkgs/by-name/sc/sc68/package.nix                            | 2 +-
 pkgs/by-name/sc/scheme-manpages/package.nix                 | 2 +-
 pkgs/by-name/sc/scilab-bin/package.nix                      | 2 +-
 pkgs/by-name/sc/scitokens-cpp/package.nix                   | 2 +-
 pkgs/by-name/sc/sct/package.nix                             | 2 +-
 pkgs/by-name/sd/sd-mux-ctrl/package.nix                     | 2 +-
 pkgs/by-name/se/seafile-server/libevhtp.nix                 | 2 +-
 pkgs/by-name/sh/sharpsat-td/package.nix                     | 2 +-
 pkgs/by-name/sh/shellnoob/package.nix                       | 2 +-
 pkgs/by-name/sh/shittier/package.nix                        | 2 +-
 pkgs/by-name/si/sieve-editor-gui/package.nix                | 2 +-
 pkgs/by-name/si/sigrok-cli/package.nix                      | 2 +-
 pkgs/by-name/si/sigrok-firmware-fx2lafw/package.nix         | 2 +-
 pkgs/by-name/si/sigutils/package.nix                        | 2 +-
 pkgs/by-name/si/siji/package.nix                            | 2 +-
 pkgs/by-name/si/silenthound/package.nix                     | 2 +-
 pkgs/by-name/si/simplenes/package.nix                       | 2 +-
 pkgs/by-name/sk/skippy-xd/package.nix                       | 2 +-
 pkgs/by-name/sk/skydns/package.nix                          | 2 +-
 pkgs/by-name/sm/smpeg2/package.nix                          | 2 +-
 pkgs/by-name/sm/smuview/package.nix                         | 2 +-
 pkgs/by-name/sn/snowblind/package.nix                       | 2 +-
 pkgs/by-name/sp/spasm-ng/package.nix                        | 2 +-
 pkgs/by-name/sp/spectral-language-server/package.nix        | 2 +-
 pkgs/by-name/sp/spike/package.nix                           | 2 +-
 pkgs/by-name/sp/spirv-llvm-translator/package.nix           | 2 +-
 pkgs/by-name/sq/sqlboiler-crdb/package.nix                  | 2 +-
 pkgs/by-name/sr/srt-to-vtt-cl/package.nix                   | 2 +-
 pkgs/by-name/ss/ssl-proxy/package.nix                       | 2 +-
 pkgs/by-name/ss/ssldump/package.nix                         | 2 +-
 pkgs/by-name/ss/sstp/package.nix                            | 2 +-
 pkgs/by-name/st/stalwart-mail/package.nix                   | 2 +-
 pkgs/by-name/st/stardust-xr-atmosphere/package.nix          | 2 +-
 pkgs/by-name/st/stardust-xr-gravity/package.nix             | 2 +-
 pkgs/by-name/st/stardust-xr-magnetar/package.nix            | 2 +-
 pkgs/by-name/st/stepreduce/package.nix                      | 2 +-
 pkgs/by-name/st/stfl/package.nix                            | 2 +-
 pkgs/by-name/st/storrent/package.nix                        | 2 +-
 pkgs/by-name/st/string-machine/package.nix                  | 2 +-
 pkgs/by-name/st/stw/package.nix                             | 2 +-
 pkgs/by-name/su/subtitleeditor/package.nix                  | 2 +-
 pkgs/by-name/su/sunxi-tools/package.nix                     | 2 +-
 pkgs/by-name/sv/svgcleaner/package.nix                      | 2 +-
 pkgs/by-name/sw/swaglyrics/package.nix                      | 2 +-
 pkgs/by-name/sw/swapview/package.nix                        | 2 +-
 pkgs/by-name/sw/swarm/package.nix                           | 2 +-
 pkgs/by-name/sw/swaycons/package.nix                        | 2 +-
 pkgs/by-name/sw/swaywsr/package.nix                         | 2 +-
 pkgs/by-name/sw/swiftshader/package.nix                     | 2 +-
 pkgs/by-name/sy/sycl-info/package.nix                       | 2 +-
 pkgs/by-name/sy/syntex/package.nix                          | 2 +-
 pkgs/by-name/sy/systemd-journal2gelf/package.nix            | 2 +-
 pkgs/by-name/ta/taizen/package.nix                          | 2 +-
 pkgs/by-name/ta/taktuk/package.nix                          | 2 +-
 pkgs/by-name/ta/taskspooler/package.nix                     | 2 +-
 pkgs/by-name/tc/tcb/package.nix                             | 2 +-
 pkgs/by-name/tc/tcount/package.nix                          | 2 +-
 pkgs/by-name/td/tdfgo/package.nix                           | 2 +-
 pkgs/by-name/td/tdns-cli/package.nix                        | 2 +-
 pkgs/by-name/te/tenere/package.nix                          | 2 +-
 pkgs/by-name/te/termsonic/package.nix                       | 2 +-
 pkgs/by-name/te/tes3cmd/package.nix                         | 2 +-
 pkgs/by-name/te/tewisay/package.nix                         | 2 +-
 pkgs/by-name/tf/tftp-hpa/package.nix                        | 2 +-
 pkgs/by-name/ti/timezonemap/package.nix                     | 2 +-
 pkgs/by-name/ti/tinyalsa/package.nix                        | 2 +-
 pkgs/by-name/tm/tmpi/package.nix                            | 2 +-
 pkgs/by-name/to/tomlc99/package.nix                         | 2 +-
 pkgs/by-name/to/tomlcpp/package.nix                         | 2 +-
 pkgs/by-name/tr/tr-patcher/package.nix                      | 2 +-
 pkgs/by-name/tr/transmission-rss/package.nix                | 2 +-
 pkgs/by-name/tr/trellis/package.nix                         | 2 +-
 pkgs/by-name/tr/triehash/package.nix                        | 2 +-
 pkgs/by-name/tt/tt-rss-plugin-auth-ldap/package.nix         | 2 +-
 pkgs/by-name/tt/tty-clock/package.nix                       | 2 +-
 pkgs/by-name/tv/tvnamer/package.nix                         | 2 +-
 pkgs/by-name/tw/twilight-kde/package.nix                    | 2 +-
 pkgs/by-name/u0/u001-font/package.nix                       | 2 +-
 pkgs/by-name/ua/ua/package.nix                              | 2 +-
 pkgs/by-name/ud/udis86/package.nix                          | 2 +-
 pkgs/by-name/ud/udunits/package.nix                         | 2 +-
 pkgs/by-name/uh/uhexen2/package.nix                         | 2 +-
 pkgs/by-name/uh/uhub/package.nix                            | 2 +-
 pkgs/by-name/ui/uif2iso/package.nix                         | 2 +-
 pkgs/by-name/un/unconvert/package.nix                       | 2 +-
 pkgs/by-name/un/undefined-medium/package.nix                | 2 +-
 pkgs/by-name/un/undistract-me/package.nix                   | 2 +-
 pkgs/by-name/un/uni-sync/package.nix                        | 2 +-
 pkgs/by-name/un/unzrip/package.nix                          | 2 +-
 pkgs/by-name/up/upspin/package.nix                          | 2 +-
 pkgs/by-name/us/usb-reset/package.nix                       | 2 +-
 pkgs/by-name/us/username-anarchy/package.nix                | 2 +-
 pkgs/by-name/us/usync/package.nix                           | 2 +-
 pkgs/by-name/ut/utpm/package.nix                            | 2 +-
 pkgs/by-name/ut/utterly-round-plasma-style/package.nix      | 2 +-
 pkgs/by-name/va/vala-lint/package.nix                       | 2 +-
 pkgs/by-name/va/vanguards/package.nix                       | 2 +-
 pkgs/by-name/vb/vboot_reference/package.nix                 | 2 +-
 pkgs/by-name/vc/vcprompt/package.nix                        | 2 +-
 pkgs/by-name/vc/vcv-rack/package.nix                        | 2 +-
 pkgs/by-name/vg/vgmtools/package.nix                        | 2 +-
 pkgs/by-name/vh/vhd2vl/package.nix                          | 2 +-
 pkgs/by-name/vi/viewnior/package.nix                        | 2 +-
 pkgs/by-name/vi/viw/package.nix                             | 2 +-
 pkgs/by-name/vk/vkmark/package.nix                          | 2 +-
 pkgs/by-name/vm/vmime/package.nix                           | 2 +-
 pkgs/by-name/vm/vmware-workstation/package.nix              | 2 +-
 pkgs/by-name/vo/vobsub2srt/package.nix                      | 2 +-
 pkgs/by-name/vo/voidmap/package.nix                         | 2 +-
 pkgs/by-name/vo/volanta/package.nix                         | 2 +-
 pkgs/by-name/vu/vul/package.nix                             | 2 +-
 pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix          | 2 +-
 pkgs/by-name/vu/vulkan-helper/package.nix                   | 2 +-
 pkgs/by-name/vu/vulnix/package.nix                          | 2 +-
 pkgs/by-name/wa/watchmate/package.nix                       | 2 +-
 pkgs/by-name/wa/wavefunctioncollapse/package.nix            | 2 +-
 pkgs/by-name/wa/wayland-proxy-virtwl/package.nix            | 2 +-
 pkgs/by-name/wa/wayv/package.nix                            | 2 +-
 pkgs/by-name/we/webdav-server-rs/package.nix                | 2 +-
 pkgs/by-name/we/wemux/package.nix                           | 2 +-
 pkgs/by-name/we/wev/package.nix                             | 2 +-
 pkgs/by-name/wg/wgautomesh/package.nix                      | 2 +-
 pkgs/by-name/wh/whereami/package.nix                        | 2 +-
 pkgs/by-name/wi/with-shell/package.nix                      | 2 +-
 pkgs/by-name/wi/witnessme/package.nix                       | 2 +-
 pkgs/by-name/wl/wl-gammactl/package.nix                     | 2 +-
 pkgs/by-name/wl/wlinhibit/package.nix                       | 2 +-
 pkgs/by-name/wl/wlock/package.nix                           | 2 +-
 pkgs/by-name/wl/wlprop/package.nix                          | 2 +-
 pkgs/by-name/wm/wmenu/package.nix                           | 2 +-
 pkgs/by-name/wm/wmii/package.nix                            | 2 +-
 pkgs/by-name/wo/wooting-udev-rules/package.nix              | 2 +-
 pkgs/by-name/ws/wshowkeys/package.nix                       | 2 +-
 pkgs/by-name/ww/wwcd/package.nix                            | 2 +-
 pkgs/by-name/x1/x11spice/package.nix                        | 2 +-
 pkgs/by-name/x2/x264/package.nix                            | 2 +-
 pkgs/by-name/x2/x2goserver/package.nix                      | 2 +-
 pkgs/by-name/x2/x2x/package.nix                             | 2 +-
 pkgs/by-name/x8/x86info/package.nix                         | 2 +-
 pkgs/by-name/xa/xalanc/package.nix                          | 2 +-
 pkgs/by-name/xc/xcape/package.nix                           | 2 +-
 pkgs/by-name/xc/xcircuit/package.nix                        | 2 +-
 pkgs/by-name/xe/xen-guest-agent/package.nix                 | 2 +-
 pkgs/by-name/xf/xfitter/package.nix                         | 2 +-
 pkgs/by-name/xi/xidel/package.nix                           | 2 +-
 pkgs/by-name/xk/xkcd-font/package.nix                       | 2 +-
 pkgs/by-name/xm/xmcp/package.nix                            | 2 +-
 pkgs/by-name/xm/xmountains/package.nix                      | 2 +-
 pkgs/by-name/xp/xpwn/package.nix                            | 2 +-
 pkgs/by-name/xs/xspim/package.nix                           | 2 +-
 pkgs/by-name/ya/yanone-kaffeesatz/package.nix               | 2 +-
 pkgs/by-name/ye/yersinia/package.nix                        | 2 +-
 pkgs/by-name/ye/yeshup/package.nix                          | 2 +-
 pkgs/by-name/ye/yex-lang/package.nix                        | 2 +-
 pkgs/by-name/za/zalgo/package.nix                           | 2 +-
 pkgs/by-name/zd/zdelta/package.nix                          | 2 +-
 pkgs/by-name/ze/zenstates/package.nix                       | 2 +-
 pkgs/by-name/ze/zeyple/package.nix                          | 2 +-
 pkgs/by-name/zi/zi/package.nix                              | 2 +-
 pkgs/by-name/zo/zotero-translation-server/package.nix       | 2 +-
 pkgs/by-name/zo/zotify/package.nix                          | 2 +-
 pkgs/by-name/zs/zsa-udev-rules/package.nix                  | 2 +-
 pkgs/by-name/zs/zsh-bd/package.nix                          | 2 +-
 pkgs/by-name/zs/zsh-better-npm-completion/package.nix       | 2 +-
 pkgs/by-name/zs/zsh-clipboard/package.nix                   | 2 +-
 pkgs/by-name/zs/zsh-history/package.nix                     | 2 +-
 pkgs/by-name/zs/zsh-prezto/package.nix                      | 2 +-
 pkgs/by-name/zs/zsh-z/package.nix                           | 2 +-
 pkgs/by-name/zt/zthrottle/package.nix                       | 2 +-
 572 files changed, 574 insertions(+), 574 deletions(-)

diff --git a/pkgs/by-name/ac/accelergy/package.nix b/pkgs/by-name/ac/accelergy/package.nix
index fbbe84894ebc..554509913d5c 100644
--- a/pkgs/by-name/ac/accelergy/package.nix
+++ b/pkgs/by-name/ac/accelergy/package.nix
@@ -4,7 +4,7 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "accelergy";
   version = "unstable-2022-05-03";
 
diff --git a/pkgs/by-name/ac/acltoolkit/package.nix b/pkgs/by-name/ac/acltoolkit/package.nix
index fe0e8da71cfa..fcaa288e186a 100644
--- a/pkgs/by-name/ac/acltoolkit/package.nix
+++ b/pkgs/by-name/ac/acltoolkit/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonPackage rec {
+python3.pkgs.buildPythonPackage {
   pname = "acltoolkit";
   version = "unstable-2023-02-03";
   format = "setuptools";
diff --git a/pkgs/by-name/ad/adcskiller/package.nix b/pkgs/by-name/ad/adcskiller/package.nix
index 210795136602..d605d2cfb820 100644
--- a/pkgs/by-name/ad/adcskiller/package.nix
+++ b/pkgs/by-name/ad/adcskiller/package.nix
@@ -5,7 +5,7 @@
   coercer,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "adcskiller";
   version = "0-unstable-2024-05-19";
   format = "other";
diff --git a/pkgs/by-name/ad/adslib/package.nix b/pkgs/by-name/ad/adslib/package.nix
index 4b3baa6c8001..aa039a0c99da 100644
--- a/pkgs/by-name/ad/adslib/package.nix
+++ b/pkgs/by-name/ad/adslib/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "adslib";
   version = "unstable-2020-08-28";
 
diff --git a/pkgs/by-name/al/alephone-apotheosis-x/package.nix b/pkgs/by-name/al/alephone-apotheosis-x/package.nix
index c24045c25c63..e31d244eac0c 100644
--- a/pkgs/by-name/al/alephone-apotheosis-x/package.nix
+++ b/pkgs/by-name/al/alephone-apotheosis-x/package.nix
@@ -4,7 +4,7 @@
   requireFile,
 }:
 
-alephone.makeWrapper rec {
+alephone.makeWrapper {
   pname = "apotheosis-x";
   version = "1.1";
   desktopName = "Marathon-Apotheosis-X";
diff --git a/pkgs/by-name/al/alephone-eternal/package.nix b/pkgs/by-name/al/alephone-eternal/package.nix
index dc5f94971f76..2ba236d7bb73 100644
--- a/pkgs/by-name/al/alephone-eternal/package.nix
+++ b/pkgs/by-name/al/alephone-eternal/package.nix
@@ -1,6 +1,6 @@
 { alephone, fetchurl }:
 
-alephone.makeWrapper rec {
+alephone.makeWrapper {
   pname = "marathon-eternal";
   version = "1.2.1";
   desktopName = "Marathon-Eternal";
diff --git a/pkgs/by-name/al/alephone-evil/package.nix b/pkgs/by-name/al/alephone-evil/package.nix
index 8cc817505ade..e157d8697055 100644
--- a/pkgs/by-name/al/alephone-evil/package.nix
+++ b/pkgs/by-name/al/alephone-evil/package.nix
@@ -1,6 +1,6 @@
 { alephone, fetchurl }:
 
-alephone.makeWrapper rec {
+alephone.makeWrapper {
   pname = "marathon-evil";
   version = "0";
   desktopName = "Marathon-Evil";
diff --git a/pkgs/by-name/al/alephone-pathways-into-darkness/package.nix b/pkgs/by-name/al/alephone-pathways-into-darkness/package.nix
index c74e11580937..f88a61d74cee 100644
--- a/pkgs/by-name/al/alephone-pathways-into-darkness/package.nix
+++ b/pkgs/by-name/al/alephone-pathways-into-darkness/package.nix
@@ -1,6 +1,6 @@
 { alephone, fetchurl }:
 
-alephone.makeWrapper rec {
+alephone.makeWrapper {
   pname = "pathways-into-darkness";
   desktopName = "Pathways-Into-Darkness";
   version = "1.1.1";
diff --git a/pkgs/by-name/al/alephone-pheonix/package.nix b/pkgs/by-name/al/alephone-pheonix/package.nix
index 052a2d7752df..369834ada525 100644
--- a/pkgs/by-name/al/alephone-pheonix/package.nix
+++ b/pkgs/by-name/al/alephone-pheonix/package.nix
@@ -1,6 +1,6 @@
 { alephone, fetchurl }:
 
-alephone.makeWrapper rec {
+alephone.makeWrapper {
   pname = "marathon-pheonix";
   desktopName = "Marathon-Pheonix";
   version = "1.3";
diff --git a/pkgs/by-name/al/alephone-red/package.nix b/pkgs/by-name/al/alephone-red/package.nix
index 691c474c444c..2d0b49ece10e 100644
--- a/pkgs/by-name/al/alephone-red/package.nix
+++ b/pkgs/by-name/al/alephone-red/package.nix
@@ -1,6 +1,6 @@
 { alephone, fetchurl }:
 
-alephone.makeWrapper rec {
+alephone.makeWrapper {
   pname = "marathon-red";
   version = "0";
   desktopName = "Marathon-Red";
diff --git a/pkgs/by-name/al/alephone-rubicon-x/package.nix b/pkgs/by-name/al/alephone-rubicon-x/package.nix
index 384a1473b437..5ac722a8ea57 100644
--- a/pkgs/by-name/al/alephone-rubicon-x/package.nix
+++ b/pkgs/by-name/al/alephone-rubicon-x/package.nix
@@ -1,6 +1,6 @@
 { alephone, fetchurl }:
 
-alephone.makeWrapper rec {
+alephone.makeWrapper {
   pname = "rubicon-x";
   version = "20150620";
   desktopName = "Marathon-Rubicon-X";
diff --git a/pkgs/by-name/al/alephone-yuge/package.nix b/pkgs/by-name/al/alephone-yuge/package.nix
index 85402ae5c9b6..ccfacfb0475e 100644
--- a/pkgs/by-name/al/alephone-yuge/package.nix
+++ b/pkgs/by-name/al/alephone-yuge/package.nix
@@ -1,6 +1,6 @@
 { alephone, fetchurl }:
 
-alephone.makeWrapper rec {
+alephone.makeWrapper {
   pname = "yuge";
   version = "0";
   desktopName = "Marathon-Yuge";
diff --git a/pkgs/by-name/al/alliance/package.nix b/pkgs/by-name/al/alliance/package.nix
index e905c47735ad..726c25a932e9 100644
--- a/pkgs/by-name/al/alliance/package.nix
+++ b/pkgs/by-name/al/alliance/package.nix
@@ -14,7 +14,7 @@
   libtool,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "alliance";
   version = "unstable-2022-01-13";
 
diff --git a/pkgs/by-name/al/alps/package.nix b/pkgs/by-name/al/alps/package.nix
index a7bda9322791..fb640e4a3712 100644
--- a/pkgs/by-name/al/alps/package.nix
+++ b/pkgs/by-name/al/alps/package.nix
@@ -6,7 +6,7 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "alps";
   version = "2022-10-18";
 
diff --git a/pkgs/by-name/al/alt-ergo/package.nix b/pkgs/by-name/al/alt-ergo/package.nix
index 8aed8f4e701c..f44a8fe7daf7 100644
--- a/pkgs/by-name/al/alt-ergo/package.nix
+++ b/pkgs/by-name/al/alt-ergo/package.nix
@@ -17,7 +17,7 @@ let
 in
 
 let
-  alt-ergo-lib = ocamlPackages.buildDunePackage rec {
+  alt-ergo-lib = ocamlPackages.buildDunePackage {
     pname = "alt-ergo-lib";
     inherit version src;
     buildInputs = with ocamlPackages; [ ppx_blob ];
diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index a344ec304eaa..2dd7f0439dcb 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -5,7 +5,7 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "althttpd";
   version = "unstable-2023-08-12";
 
diff --git a/pkgs/by-name/al/alure2/package.nix b/pkgs/by-name/al/alure2/package.nix
index 53659154bc8b..1fb5ac2d8537 100644
--- a/pkgs/by-name/al/alure2/package.nix
+++ b/pkgs/by-name/al/alure2/package.nix
@@ -9,7 +9,7 @@
   libsndfile,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "alure2";
   version = "unstable-2020-02-06";
 
diff --git a/pkgs/by-name/am/ams/package.nix b/pkgs/by-name/am/ams/package.nix
index 8cdeaae8fe9f..9b6a8107177e 100644
--- a/pkgs/by-name/am/ams/package.nix
+++ b/pkgs/by-name/am/ams/package.nix
@@ -12,7 +12,7 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ams";
   version = "unstable-2019-04-27";
 
diff --git a/pkgs/by-name/an/ananicy/package.nix b/pkgs/by-name/an/ananicy/package.nix
index 1bafff920330..bb8197bcc9b8 100644
--- a/pkgs/by-name/an/ananicy/package.nix
+++ b/pkgs/by-name/an/ananicy/package.nix
@@ -10,7 +10,7 @@
   fetchpatch,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ananicy";
   version = "unstable-2023-03-21";
 
diff --git a/pkgs/by-name/an/andagii/package.nix b/pkgs/by-name/an/andagii/package.nix
index 3900d74f98b4..08101b709407 100644
--- a/pkgs/by-name/an/andagii/package.nix
+++ b/pkgs/by-name/an/andagii/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "andagii";
   version = "1.0.2";
 
diff --git a/pkgs/by-name/an/anuko-time-tracker/package.nix b/pkgs/by-name/an/anuko-time-tracker/package.nix
index 3050118abeac..ddbc129c3a6b 100644
--- a/pkgs/by-name/an/anuko-time-tracker/package.nix
+++ b/pkgs/by-name/an/anuko-time-tracker/package.nix
@@ -6,7 +6,7 @@
   php,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "anuko-time-tracker";
   version = "1.22.19.5806";
 
diff --git a/pkgs/by-name/an/anyk/package.nix b/pkgs/by-name/an/anyk/package.nix
index cb731fde669b..7120b96043fe 100644
--- a/pkgs/by-name/an/anyk/package.nix
+++ b/pkgs/by-name/an/anyk/package.nix
@@ -107,7 +107,7 @@ stdenv.mkDerivation {
   ];
 
   desktopItems = [
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       desktopName = "ÁNYK";
       name = "anyk";
       exec = "anyk";
diff --git a/pkgs/by-name/an/anytone-emu/package.nix b/pkgs/by-name/an/anytone-emu/package.nix
index c60ac90e8166..eb4ee687b6af 100644
--- a/pkgs/by-name/an/anytone-emu/package.nix
+++ b/pkgs/by-name/an/anytone-emu/package.nix
@@ -6,7 +6,7 @@
   udev,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "anytone-emu";
   version = "unstable-2023-06-15";
 
diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 1c8a6c658580..afe59b458122 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -89,7 +89,7 @@
 let
   version = "2.7.3";
 
-  airflow-src = fetchFromGitHub rec {
+  airflow-src = fetchFromGitHub {
     owner = "apache";
     repo = "airflow";
     rev = "refs/tags/${version}";
diff --git a/pkgs/by-name/ap/apftool-rs/package.nix b/pkgs/by-name/ap/apftool-rs/package.nix
index 260f7af595e1..8305ca383dca 100644
--- a/pkgs/by-name/ap/apftool-rs/package.nix
+++ b/pkgs/by-name/ap/apftool-rs/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "apftool-rs";
   version = "0-unstable-2024-01-05";
 
diff --git a/pkgs/by-name/ap/apg/package.nix b/pkgs/by-name/ap/apg/package.nix
index 13b0fd1512ac..67dd781e75f2 100644
--- a/pkgs/by-name/ap/apg/package.nix
+++ b/pkgs/by-name/ap/apg/package.nix
@@ -5,7 +5,7 @@
   openssl,
   autoreconfHook,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "apg";
   version = "unstable-2015-01-29";
 
diff --git a/pkgs/by-name/ap/apple-cursor/package.nix b/pkgs/by-name/ap/apple-cursor/package.nix
index 2dd91c2b0a55..f4633e7c6f2b 100644
--- a/pkgs/by-name/ap/apple-cursor/package.nix
+++ b/pkgs/by-name/ap/apple-cursor/package.nix
@@ -22,7 +22,7 @@ let
   ];
   version = "2.0.1";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "apple_cursor";
   inherit version;
   inherit srcs;
diff --git a/pkgs/by-name/ap/apt-dater/package.nix b/pkgs/by-name/ap/apt-dater/package.nix
index 658d955b9ad2..d06cf9ad3bd8 100644
--- a/pkgs/by-name/ap/apt-dater/package.nix
+++ b/pkgs/by-name/ap/apt-dater/package.nix
@@ -14,7 +14,7 @@
   screen,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "apt-dater";
   version = "1.0.4-unstable-2024-10-04";
 
diff --git a/pkgs/by-name/ar/arcan/wrapper.nix b/pkgs/by-name/ar/arcan/wrapper.nix
index 114a16956e58..1d68f8926e8d 100644
--- a/pkgs/by-name/ar/arcan/wrapper.nix
+++ b/pkgs/by-name/ar/arcan/wrapper.nix
@@ -6,7 +6,7 @@
   name ? "arcan-wrapped",
 }:
 
-symlinkJoin rec {
+symlinkJoin {
   inherit name;
 
   paths = appls ++ [ arcan ];
diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
index 12c3826e131a..dd26570d6891 100644
--- a/pkgs/by-name/ar/argo-workflows/package.nix
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -11,7 +11,7 @@ let
   # We build the CLI without the static server for simplicity, but the tool is still required for
   # compilation to succeed.
   # See: https://github.com/argoproj/argo/blob/d7690e32faf2ac5842468831daf1443283703c25/Makefile#L117
-  staticfiles = pkgsBuildBuild.buildGoModule rec {
+  staticfiles = pkgsBuildBuild.buildGoModule {
     name = "staticfiles";
 
     src = fetchFromGitHub {
diff --git a/pkgs/by-name/ar/armbian-firmware/package.nix b/pkgs/by-name/ar/armbian-firmware/package.nix
index fbd066cc68cc..a8fd47cfec1c 100644
--- a/pkgs/by-name/ar/armbian-firmware/package.nix
+++ b/pkgs/by-name/ar/armbian-firmware/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
 }:
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "armbian-firmware";
   version = "unstable-2023-09-16";
 
diff --git a/pkgs/by-name/ar/arrow-glib/package.nix b/pkgs/by-name/ar/arrow-glib/package.nix
index 53bad716affb..ac61a1a98096 100644
--- a/pkgs/by-name/ar/arrow-glib/package.nix
+++ b/pkgs/by-name/ar/arrow-glib/package.nix
@@ -10,7 +10,7 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "arrow-glib";
   inherit (arrow-cpp) src version;
   sourceRoot = "${arrow-cpp.src.name}/c_glib";
diff --git a/pkgs/by-name/ar/artim-dark/package.nix b/pkgs/by-name/ar/artim-dark/package.nix
index d8d1a79863a1..28ddbd58212c 100644
--- a/pkgs/by-name/ar/artim-dark/package.nix
+++ b/pkgs/by-name/ar/artim-dark/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "artim-dark";
   version = "unstable-2021-12-29";
 
diff --git a/pkgs/by-name/as/asha-pipewire-sink/package.nix b/pkgs/by-name/as/asha-pipewire-sink/package.nix
index 4f74ecf22f22..e80af67f50e3 100644
--- a/pkgs/by-name/as/asha-pipewire-sink/package.nix
+++ b/pkgs/by-name/as/asha-pipewire-sink/package.nix
@@ -9,7 +9,7 @@
   glib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "asha-pipewire-sink";
   version = "0-unstable-2024-10-22";
 
diff --git a/pkgs/by-name/at/atinout/package.nix b/pkgs/by-name/at/atinout/package.nix
index 0ec2cfd5f423..06282bcf8535 100644
--- a/pkgs/by-name/at/atinout/package.nix
+++ b/pkgs/by-name/at/atinout/package.nix
@@ -6,7 +6,7 @@
   mount,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "atinout";
   version = "0.9.2-alpha";
 
diff --git a/pkgs/by-name/au/autospotting/package.nix b/pkgs/by-name/au/autospotting/package.nix
index c7d82905bf70..2fe8f97f56df 100644
--- a/pkgs/by-name/au/autospotting/package.nix
+++ b/pkgs/by-name/au/autospotting/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "autospotting";
   version = "unstable-2023-07-03";
 
diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
index 8091d25a2f41..06bbb5a6149d 100644
--- a/pkgs/by-name/av/avdump3/package.nix
+++ b/pkgs/by-name/av/avdump3/package.nix
@@ -7,7 +7,7 @@
   runtimeShell,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "avdump3";
   version = "8293_stable";
 
diff --git a/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix b/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix
index 6f4a9fcb110a..7aad65197ee5 100644
--- a/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix
+++ b/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix
@@ -7,7 +7,7 @@
   unstableGitUpdater,
   wayland,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "aw-watcher-window-wayland";
   version = "0-unstable-2024-10-08";
 
diff --git a/pkgs/by-name/az/azure-cli/README.md b/pkgs/by-name/az/azure-cli/README.md
index e94b101fc5e5..5907f1916f8f 100644
--- a/pkgs/by-name/az/azure-cli/README.md
+++ b/pkgs/by-name/az/azure-cli/README.md
@@ -56,7 +56,7 @@ The output should look something like this:
 Based on this, you can add an attribute to `extensions-manual.nix`:
 
 ```nix
-  azure-devops = mkAzExtension rec {
+  azure-devops = mkAzExtension {
     pname = "azure-devops";
     version = "1.0.0";
     url = "https://github.com/Azure/azure-devops-cli-extension/releases/download/20240206.1/azure_devops-${version}-py2.py3-none-any.whl";
diff --git a/pkgs/by-name/ba/badlion-client/package.nix b/pkgs/by-name/ba/badlion-client/package.nix
index f2955ba8244e..557dfbdb4c84 100644
--- a/pkgs/by-name/ba/badlion-client/package.nix
+++ b/pkgs/by-name/ba/badlion-client/package.nix
@@ -17,7 +17,7 @@ let
 
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
diff --git a/pkgs/by-name/ba/bash-my-aws/package.nix b/pkgs/by-name/ba/bash-my-aws/package.nix
index 5cfa4e54f94e..8b4c52fdadcb 100644
--- a/pkgs/by-name/ba/bash-my-aws/package.nix
+++ b/pkgs/by-name/ba/bash-my-aws/package.nix
@@ -21,7 +21,7 @@ let
     (python3.withPackages (ps: [ ps.jmespath ]))
   ];
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "bash-my-aws";
   version = "0-unstable-2025-01-22";
 
diff --git a/pkgs/by-name/bc/bc-decaf/package.nix b/pkgs/by-name/bc/bc-decaf/package.nix
index ebd22cae8be4..30535e1206c6 100644
--- a/pkgs/by-name/bc/bc-decaf/package.nix
+++ b/pkgs/by-name/bc/bc-decaf/package.nix
@@ -6,7 +6,7 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "bc-decaf";
   version = "unstable-2022-07-20";
 
diff --git a/pkgs/by-name/bd/bdt/package.nix b/pkgs/by-name/bd/bdt/package.nix
index 7de21d583f67..7400c5d74d59 100644
--- a/pkgs/by-name/bd/bdt/package.nix
+++ b/pkgs/by-name/bd/bdt/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "bdt";
   version = "0.18.0";
 
diff --git a/pkgs/by-name/bf/bfetch/package.nix b/pkgs/by-name/bf/bfetch/package.nix
index 812462e6c2e5..f7a8957e6d4f 100644
--- a/pkgs/by-name/bf/bfetch/package.nix
+++ b/pkgs/by-name/bf/bfetch/package.nix
@@ -5,7 +5,7 @@
   bash,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "bfetch";
   version = "unstable-2021-05-21";
 
diff --git a/pkgs/by-name/bl/blobby/package.nix b/pkgs/by-name/bl/blobby/package.nix
index 8a3bfbbde341..abc10a1c32d3 100644
--- a/pkgs/by-name/bl/blobby/package.nix
+++ b/pkgs/by-name/bl/blobby/package.nix
@@ -15,7 +15,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "blobby-volley";
   version = "1.1.1";
 
diff --git a/pkgs/by-name/bl/bloop/package.nix b/pkgs/by-name/bl/bloop/package.nix
index a35281aa87bd..cfc172cf4832 100644
--- a/pkgs/by-name/bl/bloop/package.nix
+++ b/pkgs/by-name/bl/bloop/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-WNMsPwBfd5EjeRbRtc06lCEVI2FVoLfrqL82OR0G7/c=";
   };
 
-  bloop-binary = fetchurl rec {
+  bloop-binary = fetchurl {
     url = "https://github.com/scalacenter/bloop/releases/download/v${version}/bloop-${platform}";
     sha256 =
       if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64 then
diff --git a/pkgs/by-name/bt/btor2tools/package.nix b/pkgs/by-name/bt/btor2tools/package.nix
index 0867c6c084df..76008417fb9e 100644
--- a/pkgs/by-name/bt/btor2tools/package.nix
+++ b/pkgs/by-name/bt/btor2tools/package.nix
@@ -6,7 +6,7 @@
   fixDarwinDylibNames,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "btor2tools";
   version = "unstable-2024-08-07";
 
diff --git a/pkgs/by-name/ca/captive-browser/package.nix b/pkgs/by-name/ca/captive-browser/package.nix
index 14e5ade875c8..50a03f917ead 100644
--- a/pkgs/by-name/ca/captive-browser/package.nix
+++ b/pkgs/by-name/ca/captive-browser/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "captive-browser";
   version = "unstable-2021-08-01";
 
diff --git a/pkgs/by-name/ca/cargo-guppy/package.nix b/pkgs/by-name/ca/cargo-guppy/package.nix
index c88d73685af7..e4d839f57aa4 100644
--- a/pkgs/by-name/ca/cargo-guppy/package.nix
+++ b/pkgs/by-name/ca/cargo-guppy/package.nix
@@ -8,7 +8,7 @@
   darwin,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "cargo-guppy";
   version = "unstable-2023-10-04";
 
diff --git a/pkgs/by-name/ca/catamaran/package.nix b/pkgs/by-name/ca/catamaran/package.nix
index 4bb45e008815..b13116b6ee22 100644
--- a/pkgs/by-name/ca/catamaran/package.nix
+++ b/pkgs/by-name/ca/catamaran/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchzip,
 }:
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "catamaran";
   version = "0-unstable-2024-03-02";
 
diff --git a/pkgs/by-name/cd/cddl/package.nix b/pkgs/by-name/cd/cddl/package.nix
index 5f67e2c4b83f..b58df69e6bf9 100644
--- a/pkgs/by-name/cd/cddl/package.nix
+++ b/pkgs/by-name/cd/cddl/package.nix
@@ -5,7 +5,7 @@
   makeBinaryWrapper,
 }:
 
-bundlerApp rec {
+bundlerApp {
   pname = "cddl";
 
   gemfile = ./Gemfile;
diff --git a/pkgs/by-name/ce/certdump/package.nix b/pkgs/by-name/ce/certdump/package.nix
index 5920877092c4..c1d6985d6d88 100644
--- a/pkgs/by-name/ce/certdump/package.nix
+++ b/pkgs/by-name/ce/certdump/package.nix
@@ -5,7 +5,7 @@
   stdenv,
 }:
 
-buildDotnetModule rec {
+buildDotnetModule {
   pname = "certdump";
   version = "0-unstable-2023-12-25";
 
diff --git a/pkgs/by-name/ce/certi/package.nix b/pkgs/by-name/ce/certi/package.nix
index d2a57932b992..2c6bbdf5475f 100644
--- a/pkgs/by-name/ce/certi/package.nix
+++ b/pkgs/by-name/ce/certi/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "certi";
   version = "0.1.0-unstable-2023-01-27";
   pyproject = true;
diff --git a/pkgs/by-name/ce/certsync/package.nix b/pkgs/by-name/ce/certsync/package.nix
index 0aa95f40d137..e0913596154b 100644
--- a/pkgs/by-name/ce/certsync/package.nix
+++ b/pkgs/by-name/ce/certsync/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "certsync";
   version = "1.5-unstable-2024-03-08";
   pyproject = true;
diff --git a/pkgs/by-name/cg/cgoban/package.nix b/pkgs/by-name/cg/cgoban/package.nix
index a143f4eb560f..be71bec127e6 100644
--- a/pkgs/by-name/cg/cgoban/package.nix
+++ b/pkgs/by-name/cg/cgoban/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   makeWrapper,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cgoban";
   version = "3.5.144";
 
diff --git a/pkgs/by-name/ch/cheesecutter/package.nix b/pkgs/by-name/ch/cheesecutter/package.nix
index ef7037ca43be..c8760d8b8a3b 100644
--- a/pkgs/by-name/ch/cheesecutter/package.nix
+++ b/pkgs/by-name/ch/cheesecutter/package.nix
@@ -7,7 +7,7 @@
   patchelf,
   SDL,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cheesecutter";
   version = "unstable-2021-02-27";
 
diff --git a/pkgs/by-name/ch/chmlib/package.nix b/pkgs/by-name/ch/chmlib/package.nix
index 6b7f22c09c8f..0fe9b47aea64 100644
--- a/pkgs/by-name/ch/chmlib/package.nix
+++ b/pkgs/by-name/ch/chmlib/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "chmlib";
   version = "0.40a";
 
diff --git a/pkgs/by-name/cl/clematis/package.nix b/pkgs/by-name/cl/clematis/package.nix
index c97a1e0cb07f..f5e3bcd82915 100644
--- a/pkgs/by-name/cl/clematis/package.nix
+++ b/pkgs/by-name/cl/clematis/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "clematis";
   version = "2022-04-16";
 
diff --git a/pkgs/by-name/cl/clog-cli/package.nix b/pkgs/by-name/cl/clog-cli/package.nix
index 3bec43a212ef..92c965f6cdc9 100644
--- a/pkgs/by-name/cl/clog-cli/package.nix
+++ b/pkgs/by-name/cl/clog-cli/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "clog-cli";
   version = "0.10.0";
 
diff --git a/pkgs/by-name/cn/cnping/package.nix b/pkgs/by-name/cn/cnping/package.nix
index 2fe587f6e5b1..c95384cd4afe 100644
--- a/pkgs/by-name/cn/cnping/package.nix
+++ b/pkgs/by-name/cn/cnping/package.nix
@@ -6,7 +6,7 @@
   xorg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cnping";
   version = "1.0.0-unstable-2024-02-29";
 
diff --git a/pkgs/by-name/co/colemak-dh/package.nix b/pkgs/by-name/co/colemak-dh/package.nix
index 76113c08a4c9..7f8f22e3aa97 100644
--- a/pkgs/by-name/co/colemak-dh/package.nix
+++ b/pkgs/by-name/co/colemak-dh/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "colemak-dh";
   version = "unstable-2022-08-07";
 
diff --git a/pkgs/by-name/co/convchain/package.nix b/pkgs/by-name/co/convchain/package.nix
index 544887e01947..c6bc8559fac8 100644
--- a/pkgs/by-name/co/convchain/package.nix
+++ b/pkgs/by-name/co/convchain/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   mono,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "convchain";
   version = "0.0pre20160901";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/co/cooper-hewitt/package.nix b/pkgs/by-name/co/cooper-hewitt/package.nix
index a85b832f2d54..facfe771d09e 100644
--- a/pkgs/by-name/co/cooper-hewitt/package.nix
+++ b/pkgs/by-name/co/cooper-hewitt/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "cooper-hewitt";
   version = "unstable-2014-06-09";
 
diff --git a/pkgs/by-name/cp/cpptoml/package.nix b/pkgs/by-name/cp/cpptoml/package.nix
index 1dac726cc7b5..9cc05daed374 100644
--- a/pkgs/by-name/cp/cpptoml/package.nix
+++ b/pkgs/by-name/cp/cpptoml/package.nix
@@ -6,7 +6,7 @@
   libcxxCmakeModule ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cpptoml";
   version = "0.4.0";
 
diff --git a/pkgs/by-name/cr/crackql/package.nix b/pkgs/by-name/cr/crackql/package.nix
index f0292a51c9a5..7bbc573c3b77 100644
--- a/pkgs/by-name/cr/crackql/package.nix
+++ b/pkgs/by-name/cr/crackql/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "crackql";
   version = "unstable-20230818";
   pyproject = true;
diff --git a/pkgs/by-name/cu/cudd/package.nix b/pkgs/by-name/cu/cudd/package.nix
index 030c18b87248..f7828a08c9c3 100644
--- a/pkgs/by-name/cu/cudd/package.nix
+++ b/pkgs/by-name/cu/cudd/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cudd";
   version = "3.0.0";
 
diff --git a/pkgs/by-name/cu/culvert/package.nix b/pkgs/by-name/cu/culvert/package.nix
index d8f17cef9ef1..96c05663d21c 100644
--- a/pkgs/by-name/cu/culvert/package.nix
+++ b/pkgs/by-name/cu/culvert/package.nix
@@ -8,7 +8,7 @@
   dtc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "culvert";
   version = "0.4.0.unstable-2024-10-17";
 
diff --git a/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix b/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix
index 143367270195..5b17d0b6b015 100644
--- a/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix
+++ b/pkgs/by-name/cu/cups-kyocera-3500-4500/package.nix
@@ -17,7 +17,7 @@ let
   kyodialog_version_long = "9.0";
   date = "20221003";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cups-kyocera-3500-4500";
   version = "${kyodialog_version_long}-${date}";
 
diff --git a/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix b/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix
index 2a263b04cfcc..04f09967942c 100644
--- a/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix
+++ b/pkgs/by-name/cu/cups-kyocera-ecosys-m552x-p502x/package.nix
@@ -6,7 +6,7 @@
   region ? "Global",
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cups-kyocera-ecosys-m552x-p502x";
   version = "8.1602";
 
diff --git a/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix b/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix
index 3ea77ae47320..97ec5a226c9d 100644
--- a/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix
+++ b/pkgs/by-name/cu/cups-pdf-to-pdf/package.nix
@@ -7,7 +7,7 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cups-pdf-to-pdf";
   version = "unstable-2021-12-22";
 
diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index c32254a94890..060efc4c84a4 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -20,7 +20,7 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "curv";
   version = "0.5-unstable-2025-01-20";
 
diff --git a/pkgs/by-name/cw/cwiid/package.nix b/pkgs/by-name/cw/cwiid/package.nix
index c9b842e6a493..b8df8f1eb16b 100644
--- a/pkgs/by-name/cw/cwiid/package.nix
+++ b/pkgs/by-name/cw/cwiid/package.nix
@@ -10,7 +10,7 @@
   gtk2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cwiid";
   version = "unstable-2010-02-21";
 
diff --git a/pkgs/by-name/cy/cyclone/package.nix b/pkgs/by-name/cy/cyclone/package.nix
index d14695e858b4..5209988b02a6 100644
--- a/pkgs/by-name/cy/cyclone/package.nix
+++ b/pkgs/by-name/cy/cyclone/package.nix
@@ -5,7 +5,7 @@
   puredata,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "cyclone";
   version = "unstable-2023-09-12";
 
diff --git a/pkgs/by-name/da/damon/package.nix b/pkgs/by-name/da/damon/package.nix
index 81f227a3c8fb..dc89187fdd17 100644
--- a/pkgs/by-name/da/damon/package.nix
+++ b/pkgs/by-name/da/damon/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "damon";
   version = "unstable-2021-10-06";
 
diff --git a/pkgs/by-name/da/darkplaces/package.nix b/pkgs/by-name/da/darkplaces/package.nix
index dd0bf83fceb7..cd9bf852657e 100644
--- a/pkgs/by-name/da/darkplaces/package.nix
+++ b/pkgs/by-name/da/darkplaces/package.nix
@@ -7,7 +7,7 @@
   SDL2,
   libvorbis,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "darkplaces";
   version = "unstable-2022-05-10";
 
diff --git a/pkgs/by-name/db/dbmonster/package.nix b/pkgs/by-name/db/dbmonster/package.nix
index 164be1d40248..1adfad927850 100644
--- a/pkgs/by-name/db/dbmonster/package.nix
+++ b/pkgs/by-name/db/dbmonster/package.nix
@@ -9,7 +9,7 @@
   wirelesstools,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "dbmonster";
   version = "unstable-2022-09-17";
   format = "other";
diff --git a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
index 503895f882f7..5c7bdef394f1 100644
--- a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
+++ b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
@@ -9,7 +9,7 @@
   libXft,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "deadpixi-sam-unstable";
   version = "2020-07-14";
 
diff --git a/pkgs/by-name/de/decoder/package.nix b/pkgs/by-name/de/decoder/package.nix
index 92478c1ab0d3..efeeadb5ef1a 100644
--- a/pkgs/by-name/de/decoder/package.nix
+++ b/pkgs/by-name/de/decoder/package.nix
@@ -6,7 +6,7 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "decoder";
   version = "unstable-2021-11-20";
 
diff --git a/pkgs/by-name/de/delayarchitect/package.nix b/pkgs/by-name/de/delayarchitect/package.nix
index 10febc979382..c44bd3ff3d72 100644
--- a/pkgs/by-name/de/delayarchitect/package.nix
+++ b/pkgs/by-name/de/delayarchitect/package.nix
@@ -15,7 +15,7 @@
   gcc-unwrapped,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "delayarchitect";
   version = "unstable-2022-01-16";
 
diff --git a/pkgs/by-name/de/devd/package.nix b/pkgs/by-name/de/devd/package.nix
index 8d1ea06b40fa..7b42ddc73f08 100644
--- a/pkgs/by-name/de/devd/package.nix
+++ b/pkgs/by-name/de/devd/package.nix
@@ -5,7 +5,7 @@
   lib,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "devd";
   version = "unstable-2020-04-27";
 
diff --git a/pkgs/by-name/di/dict-cc-py/package.nix b/pkgs/by-name/di/dict-cc-py/package.nix
index 3b5316cd633f..c13d23af1ef8 100644
--- a/pkgs/by-name/di/dict-cc-py/package.nix
+++ b/pkgs/by-name/di/dict-cc-py/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonPackage rec {
+python3.pkgs.buildPythonPackage {
   pname = "dict.cc.py";
   version = "3.1.0";
   format = "setuptools";
diff --git a/pkgs/by-name/di/diopser/package.nix b/pkgs/by-name/di/diopser/package.nix
index e93ab69c85ff..4ff1fe3a1cdc 100644
--- a/pkgs/by-name/di/diopser/package.nix
+++ b/pkgs/by-name/di/diopser/package.nix
@@ -28,7 +28,7 @@ let
     };
   };
 
-  juce = rec {
+  juce = {
     version = "unstable-2021-04-07";
     src = fetchFromGitHub {
       owner = "juce-framework";
@@ -39,7 +39,7 @@ let
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "diopser";
   version = "unstable-2021-5-13";
 
diff --git a/pkgs/by-name/di/dipc/package.nix b/pkgs/by-name/di/dipc/package.nix
index fcb6274b1d6c..3ad9d73d0857 100644
--- a/pkgs/by-name/di/dipc/package.nix
+++ b/pkgs/by-name/di/dipc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "dipc";
   version = "1.0.0";
 
diff --git a/pkgs/by-name/di/diylc/package.nix b/pkgs/by-name/di/diylc/package.nix
index 14a2949fb3ae..b56c50137d47 100644
--- a/pkgs/by-name/di/diylc/package.nix
+++ b/pkgs/by-name/di/diylc/package.nix
@@ -41,7 +41,7 @@ let
     ];
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   inherit pname version;
 
   dontUnpack = true;
diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
index d16d765b6806..0af65284066e 100644
--- a/pkgs/by-name/dj/djv/package.nix
+++ b/pkgs/by-name/dj/djv/package.nix
@@ -105,7 +105,7 @@ let
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "djv";
   version = djvVersion;
 
diff --git a/pkgs/by-name/dl/dlx/package.nix b/pkgs/by-name/dl/dlx/package.nix
index e1a9e7a435ad..4aa97c8efd28 100644
--- a/pkgs/by-name/dl/dlx/package.nix
+++ b/pkgs/by-name/dl/dlx/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "dlx";
   version = "2012-07-08";
 
diff --git a/pkgs/by-name/dn/dnsvalidator/package.nix b/pkgs/by-name/dn/dnsvalidator/package.nix
index 34077e9f1d26..c03a46b0f610 100644
--- a/pkgs/by-name/dn/dnsvalidator/package.nix
+++ b/pkgs/by-name/dn/dnsvalidator/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "dnsvalidator";
   version = "0.1-unstable-2023-01-17";
   pyproject = true;
diff --git a/pkgs/by-name/do/dolbybcsoftwaredecode/package.nix b/pkgs/by-name/do/dolbybcsoftwaredecode/package.nix
index a4d6c750a314..1484bc9376a5 100644
--- a/pkgs/by-name/do/dolbybcsoftwaredecode/package.nix
+++ b/pkgs/by-name/do/dolbybcsoftwaredecode/package.nix
@@ -6,7 +6,7 @@
   fpc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "dolbybcsoftwaredecode";
   version = "april-2018";
 
diff --git a/pkgs/by-name/dr/droidmote/package.nix b/pkgs/by-name/dr/droidmote/package.nix
index 76224c8ee8e2..e954b9ebbf00 100644
--- a/pkgs/by-name/dr/droidmote/package.nix
+++ b/pkgs/by-name/dr/droidmote/package.nix
@@ -37,7 +37,7 @@ let
     };
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "droidmote";
   version = "3.0.6";
 
diff --git a/pkgs/by-name/dr/drone-runner-exec/package.nix b/pkgs/by-name/dr/drone-runner-exec/package.nix
index 75436cfc8e4e..2a0f73c8914d 100644
--- a/pkgs/by-name/dr/drone-runner-exec/package.nix
+++ b/pkgs/by-name/dr/drone-runner-exec/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "drone-runner-exec";
   version = "unstable-2020-04-19";
 
diff --git a/pkgs/by-name/ds/dsd/package.nix b/pkgs/by-name/ds/dsd/package.nix
index cc91139b1871..d45d20b9259f 100644
--- a/pkgs/by-name/ds/dsd/package.nix
+++ b/pkgs/by-name/ds/dsd/package.nix
@@ -12,7 +12,7 @@
 
 assert portaudioSupport -> portaudio != null;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "dsd";
   version = "2022-03-14";
 
diff --git a/pkgs/by-name/ds/dsf2flac/package.nix b/pkgs/by-name/ds/dsf2flac/package.nix
index 3b08dae1f485..0296c08a4429 100644
--- a/pkgs/by-name/ds/dsf2flac/package.nix
+++ b/pkgs/by-name/ds/dsf2flac/package.nix
@@ -11,7 +11,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "dsf2flac";
   version = "unstable-2021-07-31";
 
diff --git a/pkgs/by-name/du/dumpnar/package.nix b/pkgs/by-name/du/dumpnar/package.nix
index 9206ae22c956..ab087cde27a6 100644
--- a/pkgs/by-name/du/dumpnar/package.nix
+++ b/pkgs/by-name/du/dumpnar/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "dumpnar";
   version = "unstable-2023-01-01";
 
diff --git a/pkgs/by-name/dw/dwarf2json/package.nix b/pkgs/by-name/dw/dwarf2json/package.nix
index 05e3983dd41f..fce284d28862 100644
--- a/pkgs/by-name/dw/dwarf2json/package.nix
+++ b/pkgs/by-name/dw/dwarf2json/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "dwarf2json";
   version = "unstable-2021-04-15";
 
diff --git a/pkgs/by-name/dy/dydisnix/package.nix b/pkgs/by-name/dy/dydisnix/package.nix
index 0a9f6473d130..55c1096fc295 100644
--- a/pkgs/by-name/dy/dydisnix/package.nix
+++ b/pkgs/by-name/dy/dydisnix/package.nix
@@ -16,7 +16,7 @@
   disnix,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "unstable-2020-11-02";
   pname = "dydisnix";
 
diff --git a/pkgs/by-name/e2/e2tools/package.nix b/pkgs/by-name/e2/e2tools/package.nix
index a4544c5fa093..b8a6d72b9517 100644
--- a/pkgs/by-name/e2/e2tools/package.nix
+++ b/pkgs/by-name/e2/e2tools/package.nix
@@ -7,7 +7,7 @@
   e2fsprogs,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "e2tools";
   version = "0.1.0";
 
diff --git a/pkgs/by-name/eb/ebpf-usb/package.nix b/pkgs/by-name/eb/ebpf-usb/package.nix
index 6b721e968981..e030816c2392 100644
--- a/pkgs/by-name/eb/ebpf-usb/package.nix
+++ b/pkgs/by-name/eb/ebpf-usb/package.nix
@@ -5,7 +5,7 @@
   bcc,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "ebpf-usb";
   version = "unstable-2022-04-03";
   pyproject = false;
diff --git a/pkgs/by-name/el/element-web/package.nix b/pkgs/by-name/el/element-web/package.nix
index b43013d179d1..a5dbaf77b7b4 100644
--- a/pkgs/by-name/el/element-web/package.nix
+++ b/pkgs/by-name/el/element-web/package.nix
@@ -9,7 +9,7 @@
 if (conf == { }) then
   element-web-unwrapped
 else
-  stdenv.mkDerivation rec {
+  stdenv.mkDerivation {
     pname = "${element-web-unwrapped.pname}-wrapped";
     inherit (element-web-unwrapped) version meta;
 
diff --git a/pkgs/by-name/el/elfx86exts/package.nix b/pkgs/by-name/el/elfx86exts/package.nix
index b51444419b9c..f5b13ed106b3 100644
--- a/pkgs/by-name/el/elfx86exts/package.nix
+++ b/pkgs/by-name/el/elfx86exts/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "elfx86exts";
   version = "unstable-2023-04-20";
 
diff --git a/pkgs/by-name/em/em100/package.nix b/pkgs/by-name/em/em100/package.nix
index a57e322e338e..c755b66869e4 100644
--- a/pkgs/by-name/em/em100/package.nix
+++ b/pkgs/by-name/em/em100/package.nix
@@ -7,7 +7,7 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "em100";
   version = "0-unstable-2024-11-14";
 
diff --git a/pkgs/by-name/em/emu2/package.nix b/pkgs/by-name/em/emu2/package.nix
index 6218783f76df..d246760dd9c6 100644
--- a/pkgs/by-name/em/emu2/package.nix
+++ b/pkgs/by-name/em/emu2/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "emu2";
   version = "0.pre+unstable=2021-09-22";
 
diff --git a/pkgs/by-name/en/enblend-enfuse/package.nix b/pkgs/by-name/en/enblend-enfuse/package.nix
index c0065c1bdb82..931359afb433 100644
--- a/pkgs/by-name/en/enblend-enfuse/package.nix
+++ b/pkgs/by-name/en/enblend-enfuse/package.nix
@@ -19,7 +19,7 @@
   texliveSmall,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "enblend-enfuse";
   version = "unstable-2022-03-06";
 
diff --git a/pkgs/by-name/en/endgame-singularity/package.nix b/pkgs/by-name/en/endgame-singularity/package.nix
index c32eccacdb0f..38b8a4fcab45 100644
--- a/pkgs/by-name/en/endgame-singularity/package.nix
+++ b/pkgs/by-name/en/endgame-singularity/package.nix
@@ -24,7 +24,7 @@ let
   };
 in
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   inherit pname version;
 
   srcs = [ main_src ] ++ lib.optional enableDefaultMusicPack music_src;
diff --git a/pkgs/by-name/ev/eventlog/package.nix b/pkgs/by-name/ev/eventlog/package.nix
index ee503578ec3e..5fda1f8c431e 100644
--- a/pkgs/by-name/ev/eventlog/package.nix
+++ b/pkgs/by-name/ev/eventlog/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "eventlog";
   version = "0.2.13";
 
diff --git a/pkgs/by-name/ex/excalidraw_export/package.nix b/pkgs/by-name/ex/excalidraw_export/package.nix
index e265af7ed94b..3ee0f2e1c1bc 100644
--- a/pkgs/by-name/ex/excalidraw_export/package.nix
+++ b/pkgs/by-name/ex/excalidraw_export/package.nix
@@ -8,7 +8,7 @@
   stdenv,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage {
   pname = "excalidraw_export";
   version = "1.1.0";
 
diff --git a/pkgs/by-name/ex/exe2hex/package.nix b/pkgs/by-name/ex/exe2hex/package.nix
index 0c603eb6c3fa..828bdc08b647 100644
--- a/pkgs/by-name/ex/exe2hex/package.nix
+++ b/pkgs/by-name/ex/exe2hex/package.nix
@@ -5,7 +5,7 @@
   expect,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "exe2hex";
   version = "1.5.2-unstable-2020-04-27";
   pyproject = false;
diff --git a/pkgs/by-name/ex/exifprobe/package.nix b/pkgs/by-name/ex/exifprobe/package.nix
index 859232ebc08c..9e4ba63a1175 100644
--- a/pkgs/by-name/ex/exifprobe/package.nix
+++ b/pkgs/by-name/ex/exifprobe/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "exifprobe";
   version = "unstable-2018-06-19";
 
diff --git a/pkgs/by-name/fa/fasttext/package.nix b/pkgs/by-name/fa/fasttext/package.nix
index 1d102d9065e0..d8989f98e011 100644
--- a/pkgs/by-name/fa/fasttext/package.nix
+++ b/pkgs/by-name/fa/fasttext/package.nix
@@ -5,7 +5,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "fasttext";
   version = "0.9.2-unstable-2023-11-28";
 
diff --git a/pkgs/by-name/fb/fbpanel/package.nix b/pkgs/by-name/fb/fbpanel/package.nix
index eb9f16a0d87e..bf62ae6d41da 100644
--- a/pkgs/by-name/fb/fbpanel/package.nix
+++ b/pkgs/by-name/fb/fbpanel/package.nix
@@ -16,7 +16,7 @@
   pypy2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "fbpanel";
   version = "7.0";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/fb/fbvnc/package.nix b/pkgs/by-name/fb/fbvnc/package.nix
index 83e476a48507..3e8072ac3946 100644
--- a/pkgs/by-name/fb/fbvnc/package.nix
+++ b/pkgs/by-name/fb/fbvnc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "fbvnc";
   version = "1.0.2";
 
diff --git a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
index ff1a8615ab79..a19a0f5dafd5 100644
--- a/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
+++ b/pkgs/by-name/ff/ffmpegthumbnailer/package.nix
@@ -9,7 +9,7 @@
   libjpeg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ffmpegthumbnailer";
   version = "unstable-2024-01-04";
 
diff --git a/pkgs/by-name/ff/ffts/package.nix b/pkgs/by-name/ff/ffts/package.nix
index 50ea6c26d21b..edb468c2e8fd 100644
--- a/pkgs/by-name/ff/ffts/package.nix
+++ b/pkgs/by-name/ff/ffts/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ffts";
   version = "0-unstable-2019-03-19";
 
diff --git a/pkgs/by-name/fg/fgqcanvas/package.nix b/pkgs/by-name/fg/fgqcanvas/package.nix
index 33edfdf380f3..1fd2e74ff5a6 100644
--- a/pkgs/by-name/fg/fgqcanvas/package.nix
+++ b/pkgs/by-name/fg/fgqcanvas/package.nix
@@ -7,7 +7,7 @@
   qt5,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "fgqcanvas";
   version = "0-unstable-2024-02-11";
 
diff --git a/pkgs/by-name/fi/firmware-updater/package.nix b/pkgs/by-name/fi/firmware-updater/package.nix
index 8232106d885c..56fd6f9f8eef 100644
--- a/pkgs/by-name/fi/firmware-updater/package.nix
+++ b/pkgs/by-name/fi/firmware-updater/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 }:
 
-flutter.buildFlutterApplication rec {
+flutter.buildFlutterApplication {
   pname = "firmware-updater";
   version = "0-unstable-2024-20-11";
 
diff --git a/pkgs/by-name/fi/fish-irssi/package.nix b/pkgs/by-name/fi/fish-irssi/package.nix
index 2421017aab0c..bac04b17db67 100644
--- a/pkgs/by-name/fi/fish-irssi/package.nix
+++ b/pkgs/by-name/fi/fish-irssi/package.nix
@@ -9,7 +9,7 @@
   irssi,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "fish-irssi";
   version = "unstable-2021-04-16";
 
diff --git a/pkgs/by-name/fl/flam3/package.nix b/pkgs/by-name/fl/flam3/package.nix
index 5913031ad894..d664a6cfaf22 100644
--- a/pkgs/by-name/fl/flam3/package.nix
+++ b/pkgs/by-name/fl/flam3/package.nix
@@ -8,7 +8,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "flam3";
   version = "3.1.1+date=2018-04-12";
 
diff --git a/pkgs/by-name/fl/flasm/package.nix b/pkgs/by-name/fl/flasm/package.nix
index c9bd4e432ec4..5f51279ebb67 100644
--- a/pkgs/by-name/fl/flasm/package.nix
+++ b/pkgs/by-name/fl/flasm/package.nix
@@ -10,7 +10,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "flasm";
   version = "1.64";
 
diff --git a/pkgs/by-name/fl/fluxboxlauncher/package.nix b/pkgs/by-name/fl/fluxboxlauncher/package.nix
index 511def3f7008..b02e645a3829 100644
--- a/pkgs/by-name/fl/fluxboxlauncher/package.nix
+++ b/pkgs/by-name/fl/fluxboxlauncher/package.nix
@@ -13,7 +13,7 @@
   fluxbox,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "fluxboxlauncher";
   version = "0.2.1";
 
diff --git a/pkgs/by-name/fo/focus/package.nix b/pkgs/by-name/fo/focus/package.nix
index 016c253eec33..ac66ed07877a 100644
--- a/pkgs/by-name/fo/focus/package.nix
+++ b/pkgs/by-name/fo/focus/package.nix
@@ -6,7 +6,7 @@
   libXinerama,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "focus";
   version = "unstable-2021-02-23";
 
diff --git a/pkgs/by-name/fo/formatjson5/package.nix b/pkgs/by-name/fo/formatjson5/package.nix
index 9e238c142287..000dae2e8e34 100644
--- a/pkgs/by-name/fo/formatjson5/package.nix
+++ b/pkgs/by-name/fo/formatjson5/package.nix
@@ -8,7 +8,7 @@
   fetchpatch,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "formatjson5";
   version = "0.2.6";
 
diff --git a/pkgs/by-name/fo/foxtrotgps/package.nix b/pkgs/by-name/fo/foxtrotgps/package.nix
index 43e176471a5c..911f9e88b7c7 100644
--- a/pkgs/by-name/fo/foxtrotgps/package.nix
+++ b/pkgs/by-name/fo/foxtrotgps/package.nix
@@ -32,7 +32,7 @@ let
     };
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "foxtrotgps";
   version = "1.2.2+331";
 
diff --git a/pkgs/by-name/fp/fparser/package.nix b/pkgs/by-name/fp/fparser/package.nix
index 389b0e5b88eb..ac0d6c6e1381 100644
--- a/pkgs/by-name/fp/fparser/package.nix
+++ b/pkgs/by-name/fp/fparser/package.nix
@@ -5,7 +5,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "fparser";
   version = "unstable-2015-09-25";
 
diff --git a/pkgs/by-name/fr/freeorion/package.nix b/pkgs/by-name/fr/freeorion/package.nix
index fd0f2dcf5ba3..32162a5871e0 100644
--- a/pkgs/by-name/fr/freeorion/package.nix
+++ b/pkgs/by-name/fr/freeorion/package.nix
@@ -22,7 +22,7 @@
 , libxslt
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "freeorion";
   version = "0.5.0.1-unstable-2024-07-28";
 
diff --git a/pkgs/by-name/fr/frozen/package.nix b/pkgs/by-name/fr/frozen/package.nix
index 06f38a00e0b7..dfd96c7ce58a 100644
--- a/pkgs/by-name/fr/frozen/package.nix
+++ b/pkgs/by-name/fr/frozen/package.nix
@@ -6,7 +6,7 @@
   ninja,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "frozen";
   # pin to a newer release if frozen releases again, see cesanta/frozen#72
   version = "unstable-2021-02-23";
diff --git a/pkgs/by-name/fr/frr/clippy-helper.nix b/pkgs/by-name/fr/frr/clippy-helper.nix
index 608716b45f6b..6df78f385f8a 100644
--- a/pkgs/by-name/fr/frr/clippy-helper.nix
+++ b/pkgs/by-name/fr/frr/clippy-helper.nix
@@ -15,7 +15,7 @@
 
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "frr-clippy-helper";
   version = frrVersion;
 
diff --git a/pkgs/by-name/fu/funnelweb/package.nix b/pkgs/by-name/fu/funnelweb/package.nix
index ba285ec46e7f..457d89f5a5df 100644
--- a/pkgs/by-name/fu/funnelweb/package.nix
+++ b/pkgs/by-name/fu/funnelweb/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "funnelweb";
   version = "3.20";
 
diff --git a/pkgs/by-name/fz/fzf-zsh/package.nix b/pkgs/by-name/fz/fzf-zsh/package.nix
index 1e8dc13d1e25..5f64c479548b 100644
--- a/pkgs/by-name/fz/fzf-zsh/package.nix
+++ b/pkgs/by-name/fz/fzf-zsh/package.nix
@@ -5,7 +5,7 @@
   fzf,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "fzf-zsh-unstable";
   version = "2019-09-09";
 
diff --git a/pkgs/by-name/g1/g15daemon/package.nix b/pkgs/by-name/g1/g15daemon/package.nix
index cb415da29743..5f01cd57a2cf 100644
--- a/pkgs/by-name/g1/g15daemon/package.nix
+++ b/pkgs/by-name/g1/g15daemon/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     let
       patch =
         fname: sha256:
-        fetchurl rec {
+        fetchurl {
           url = "https://raw.githubusercontent.com/archlinux/svntogit-community/c0b0b6d4d6d7b79eca68123b20e0c9fb82e1c6e1/g15daemon/trunk/${pname}-${version}-${fname}.patch";
           name = "${fname}.patch";
           inherit sha256;
diff --git a/pkgs/by-name/g9/g933-utils/package.nix b/pkgs/by-name/g9/g933-utils/package.nix
index 8340e2693d48..402c6609cfa7 100644
--- a/pkgs/by-name/g9/g933-utils/package.nix
+++ b/pkgs/by-name/g9/g933-utils/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "g933-utils";
   version = "unstable-2021-11-19";
 
diff --git a/pkgs/by-name/ga/galah/package.nix b/pkgs/by-name/ga/galah/package.nix
index d384aa76796f..92b6aa0b80c8 100644
--- a/pkgs/by-name/ga/galah/package.nix
+++ b/pkgs/by-name/ga/galah/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "galah";
   version = "0-unstable-2024-04-28";
 
diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
index 9593a4c52b32..c1279c0eb02b 100644
--- a/pkgs/by-name/gd/gdevelop/package.nix
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -22,7 +22,7 @@ let
   dontPatchELF = true;
 
 in
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 {
   inherit pname version src;
 
   meta = {
diff --git a/pkgs/by-name/gd/gdmap/package.nix b/pkgs/by-name/gd/gdmap/package.nix
index 57f9080d3d4e..8e64fad0d086 100644
--- a/pkgs/by-name/gd/gdmap/package.nix
+++ b/pkgs/by-name/gd/gdmap/package.nix
@@ -11,7 +11,7 @@
   gettext,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gdmap";
   version = "1.2.0";
 
diff --git a/pkgs/by-name/ge/gem/package.nix b/pkgs/by-name/ge/gem/package.nix
index 5b5b70b763c6..cb705728bf76 100644
--- a/pkgs/by-name/ge/gem/package.nix
+++ b/pkgs/by-name/ge/gem/package.nix
@@ -14,7 +14,7 @@
   file,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gem-unstable";
   version = "2023-07-28";
 
diff --git a/pkgs/by-name/ge/gerbera/package.nix b/pkgs/by-name/ge/gerbera/package.nix
index 5f0583822079..0ac7203bddb0 100644
--- a/pkgs/by-name/ge/gerbera/package.nix
+++ b/pkgs/by-name/ge/gerbera/package.nix
@@ -43,7 +43,7 @@
 }:
 
 let
-  libupnp' = libupnp.overrideAttrs (super: rec {
+  libupnp' = libupnp.overrideAttrs (super: {
     cmakeFlags = super.cmakeFlags or [ ] ++ [
       "-Dblocking_tcp_connections=OFF"
       "-Dreuseaddr=ON"
diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
index e10fb5106c9f..c78f8adaaa5a 100644
--- a/pkgs/by-name/gh/ghstack/package.nix
+++ b/pkgs/by-name/gh/ghstack/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "ghstack";
   version = "0.9.4";
   pyproject = true;
diff --git a/pkgs/by-name/gi/gifticlib/package.nix b/pkgs/by-name/gi/gifticlib/package.nix
index ecfe3f32819c..d20a554c318b 100644
--- a/pkgs/by-name/gi/gifticlib/package.nix
+++ b/pkgs/by-name/gi/gifticlib/package.nix
@@ -8,7 +8,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gifticlib";
   version = "unstable-2020-07-07";
 
diff --git a/pkgs/by-name/gi/git-annex-utils/package.nix b/pkgs/by-name/gi/git-annex-utils/package.nix
index bf9fd8d70898..a43e778d2b24 100644
--- a/pkgs/by-name/gi/git-annex-utils/package.nix
+++ b/pkgs/by-name/gi/git-annex-utils/package.nix
@@ -8,7 +8,7 @@
   gmp,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "git-annex-utils";
   version = "0.04-3-g531bb33";
   src = fetchgit {
diff --git a/pkgs/by-name/gi/git-appraise/package.nix b/pkgs/by-name/gi/git-appraise/package.nix
index f1b682f24574..5ff8b3e78932 100644
--- a/pkgs/by-name/gi/git-appraise/package.nix
+++ b/pkgs/by-name/gi/git-appraise/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "git-appraise";
   version = "unstable-2022-04-13";
 
diff --git a/pkgs/by-name/gi/git-wait/package.nix b/pkgs/by-name/gi/git-wait/package.nix
index 7af9e021c9ac..8288a70d3c06 100644
--- a/pkgs/by-name/gi/git-wait/package.nix
+++ b/pkgs/by-name/gi/git-wait/package.nix
@@ -7,7 +7,7 @@
   git,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "git-wait";
   version = "0.4.0-unstable-2024-12-01";
 
diff --git a/pkgs/by-name/gi/git2cl/package.nix b/pkgs/by-name/gi/git2cl/package.nix
index e9074f3dd419..35ad49505986 100644
--- a/pkgs/by-name/gi/git2cl/package.nix
+++ b/pkgs/by-name/gi/git2cl/package.nix
@@ -5,7 +5,7 @@
   perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "git2cl";
   version = "unstable-2008-08-27";
 
diff --git a/pkgs/by-name/gl/gladtex/package.nix b/pkgs/by-name/gl/gladtex/package.nix
index 06827fb8a5b2..03b584e750d4 100644
--- a/pkgs/by-name/gl/gladtex/package.nix
+++ b/pkgs/by-name/gl/gladtex/package.nix
@@ -4,7 +4,7 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage {
   pname = "gladtex";
   version = "unstable-2023-01-22";
 
diff --git a/pkgs/by-name/gl/glasskube/package.nix b/pkgs/by-name/gl/glasskube/package.nix
index 7b3433834157..abff5f748425 100644
--- a/pkgs/by-name/gl/glasskube/package.nix
+++ b/pkgs/by-name/gl/glasskube/package.nix
@@ -15,7 +15,7 @@ let
     tag = "v${version}";
     hash = "sha256-456kMO7KappYI2FuHA8g+uhkJNCGCxb/9zmleZqu6SQ=";
   };
-  web-bundle = buildNpmPackage rec {
+  web-bundle = buildNpmPackage {
     inherit version;
     pname = "glasskube-web-bundle";
 
diff --git a/pkgs/by-name/gm/gmqcc/package.nix b/pkgs/by-name/gm/gmqcc/package.nix
index a91b8784400b..084e04450678 100644
--- a/pkgs/by-name/gm/gmqcc/package.nix
+++ b/pkgs/by-name/gm/gmqcc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gmqcc";
   version = "0-unstable-2023-05-05";
 
diff --git a/pkgs/by-name/gn/gnomecast/package.nix b/pkgs/by-name/gn/gnomecast/package.nix
index 6c6c741a9642..f3ed3e441d14 100644
--- a/pkgs/by-name/gn/gnomecast/package.nix
+++ b/pkgs/by-name/gn/gnomecast/package.nix
@@ -10,7 +10,7 @@
 }:
 
 with python3Packages;
-buildPythonApplication rec {
+buildPythonApplication {
   pname = "gnomecast";
   version = "unstable-2022-04-23";
 
diff --git a/pkgs/by-name/gn/gnulib/package.nix b/pkgs/by-name/gn/gnulib/package.nix
index 6a9d2fe5894b..73fce1a75848 100644
--- a/pkgs/by-name/gn/gnulib/package.nix
+++ b/pkgs/by-name/gn/gnulib/package.nix
@@ -6,7 +6,7 @@
   perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gnulib";
   version = "20241001";
 
diff --git a/pkgs/by-name/go/go-bare/package.nix b/pkgs/by-name/go/go-bare/package.nix
index 7b739d210bff..67a1f64ec33a 100644
--- a/pkgs/by-name/go/go-bare/package.nix
+++ b/pkgs/by-name/go/go-bare/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "go-bare";
   version = "0-unstable-2021-04-06";
 
diff --git a/pkgs/by-name/go/go-bindata-assetfs/package.nix b/pkgs/by-name/go/go-bindata-assetfs/package.nix
index 0d6e3eb7a6a6..7e2dd52da1a3 100644
--- a/pkgs/by-name/go/go-bindata-assetfs/package.nix
+++ b/pkgs/by-name/go/go-bindata-assetfs/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "go-bindata-assetfs";
   version = "unstable-2022-04-12";
 
diff --git a/pkgs/by-name/go/go-font/package.nix b/pkgs/by-name/go/go-font/package.nix
index 436647f59062..852f2680b63f 100644
--- a/pkgs/by-name/go/go-font/package.nix
+++ b/pkgs/by-name/go/go-font/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "go-font";
   version = "2.010";
 
diff --git a/pkgs/by-name/go/go-landlock/package.nix b/pkgs/by-name/go/go-landlock/package.nix
index 52c1e7890a36..6be26c1b0d3b 100644
--- a/pkgs/by-name/go/go-landlock/package.nix
+++ b/pkgs/by-name/go/go-landlock/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "go-landlock";
   version = "0-unstable-2024-02-16";
 
diff --git a/pkgs/by-name/go/go-outline/package.nix b/pkgs/by-name/go/go-outline/package.nix
index 25ce29dd69de..042d8f92418e 100644
--- a/pkgs/by-name/go/go-outline/package.nix
+++ b/pkgs/by-name/go/go-outline/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "go-outline";
   version = "unstable-2021-06-08";
 
diff --git a/pkgs/by-name/go/go-sct/package.nix b/pkgs/by-name/go/go-sct/package.nix
index 80d244d136c2..2ebda20800a5 100644
--- a/pkgs/by-name/go/go-sct/package.nix
+++ b/pkgs/by-name/go/go-sct/package.nix
@@ -6,7 +6,7 @@
   wayland,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "go-sct";
   version = "unstable-2022-01-32";
 
diff --git a/pkgs/by-name/go/goconvey/package.nix b/pkgs/by-name/go/goconvey/package.nix
index ce8323ab027f..f30afb956c40 100644
--- a/pkgs/by-name/go/goconvey/package.nix
+++ b/pkgs/by-name/go/goconvey/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "goconvey";
   version = "1.8.1-unstable-2024-03-06";
 
diff --git a/pkgs/by-name/go/gohai/package.nix b/pkgs/by-name/go/gohai/package.nix
index 8ce3dffd99fd..0f9d84507605 100644
--- a/pkgs/by-name/go/gohai/package.nix
+++ b/pkgs/by-name/go/gohai/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "gohai";
   version = "unstable-2022-04-12";
 
diff --git a/pkgs/by-name/go/gohufont/package.nix b/pkgs/by-name/go/gohufont/package.nix
index 6310db9daf93..6aedda0d0be8 100644
--- a/pkgs/by-name/go/gohufont/package.nix
+++ b/pkgs/by-name/go/gohufont/package.nix
@@ -8,7 +8,7 @@
   libfaketime,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gohufont";
   version = "2.1";
 
diff --git a/pkgs/by-name/go/golint/package.nix b/pkgs/by-name/go/golint/package.nix
index d1a29e512cc3..172769eeba77 100644
--- a/pkgs/by-name/go/golint/package.nix
+++ b/pkgs/by-name/go/golint/package.nix
@@ -4,7 +4,7 @@
   fetchgit,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "golint";
   version = "unstable-2020-12-08";
 
diff --git a/pkgs/by-name/go/gollum/package.nix b/pkgs/by-name/go/gollum/package.nix
index b9b1395fae6f..47c5e2a01e5d 100644
--- a/pkgs/by-name/go/gollum/package.nix
+++ b/pkgs/by-name/go/gollum/package.nix
@@ -7,7 +7,7 @@
   nixosTests,
 }:
 
-bundlerApp rec {
+bundlerApp {
   pname = "gollum";
   exes = [ "gollum" ];
 
diff --git a/pkgs/by-name/go/gomacro/package.nix b/pkgs/by-name/go/gomacro/package.nix
index 237070036b04..b14880adb2a0 100644
--- a/pkgs/by-name/go/gomacro/package.nix
+++ b/pkgs/by-name/go/gomacro/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "gomacro";
   version = "2.7-unstable-2024-01-07";
 
diff --git a/pkgs/by-name/gr/gradience/package.nix b/pkgs/by-name/gr/gradience/package.nix
index ebde30fff678..d1718efec750 100644
--- a/pkgs/by-name/gr/gradience/package.nix
+++ b/pkgs/by-name/gr/gradience/package.nix
@@ -21,7 +21,7 @@
   gobject-introspection,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "gradience";
   version = "0.4.1";
 
diff --git a/pkgs/by-name/gr/graphpython/package.nix b/pkgs/by-name/gr/graphpython/package.nix
index f9c583d48745..3e53d4c05b64 100644
--- a/pkgs/by-name/gr/graphpython/package.nix
+++ b/pkgs/by-name/gr/graphpython/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "graphpython";
   version = "1.0-unstable-2024-07-28";
   pyproject = true;
diff --git a/pkgs/by-name/gr/graphqlmaker/package.nix b/pkgs/by-name/gr/graphqlmaker/package.nix
index 265b63112dfe..a692a4b5432f 100644
--- a/pkgs/by-name/gr/graphqlmaker/package.nix
+++ b/pkgs/by-name/gr/graphqlmaker/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "graphqlmaker";
   version = "0-unstable-2024-05-18";
 
diff --git a/pkgs/by-name/gr/graphqlmap/package.nix b/pkgs/by-name/gr/graphqlmap/package.nix
index 28362e2daacc..eb81d9457fbc 100644
--- a/pkgs/by-name/gr/graphqlmap/package.nix
+++ b/pkgs/by-name/gr/graphqlmap/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "graphqlmap";
   version = "unstable-2022-01-17";
   format = "setuptools";
diff --git a/pkgs/by-name/gr/grb/package.nix b/pkgs/by-name/gr/grb/package.nix
index e1e28567c60b..84dab0e97dfc 100644
--- a/pkgs/by-name/gr/grb/package.nix
+++ b/pkgs/by-name/gr/grb/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "grb";
   version = "unstable-2022-07-02";
 
diff --git a/pkgs/by-name/gt/gtk-frdp/package.nix b/pkgs/by-name/gt/gtk-frdp/package.nix
index 76689b893d9b..fdd63978bf43 100644
--- a/pkgs/by-name/gt/gtk-frdp/package.nix
+++ b/pkgs/by-name/gt/gtk-frdp/package.nix
@@ -14,7 +14,7 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gtk-frdp";
   version = "0-unstable-2024-12-23";
 
diff --git a/pkgs/by-name/gu/guile-xcb/package.nix b/pkgs/by-name/gu/guile-xcb/package.nix
index e85f093f9f8a..44a59593d38c 100644
--- a/pkgs/by-name/gu/guile-xcb/package.nix
+++ b/pkgs/by-name/gu/guile-xcb/package.nix
@@ -8,7 +8,7 @@
   texinfo,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "guile-xcb";
   version = "unstable-2017-05-29";
 
diff --git a/pkgs/by-name/ha/handlr/package.nix b/pkgs/by-name/ha/handlr/package.nix
index fe5d4be96515..4c573f30d86e 100644
--- a/pkgs/by-name/ha/handlr/package.nix
+++ b/pkgs/by-name/ha/handlr/package.nix
@@ -8,7 +8,7 @@
   installShellFiles,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "handlr";
   version = "unstable-2021-08-29";
 
diff --git a/pkgs/by-name/ha/hasmail/package.nix b/pkgs/by-name/ha/hasmail/package.nix
index 8c4317b13eb8..37527ea842f4 100644
--- a/pkgs/by-name/ha/hasmail/package.nix
+++ b/pkgs/by-name/ha/hasmail/package.nix
@@ -8,7 +8,7 @@
   gtk2,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "hasmail-unstable";
   version = "2019-08-24";
 
diff --git a/pkgs/by-name/ha/haste-server/package.nix b/pkgs/by-name/ha/haste-server/package.nix
index 95a0317ca6d9..0a1e3f617d60 100644
--- a/pkgs/by-name/ha/haste-server/package.nix
+++ b/pkgs/by-name/ha/haste-server/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage {
   pname = "haste-server";
   version = "unstable-2023-03-06";
 
diff --git a/pkgs/by-name/he/hekatomb/package.nix b/pkgs/by-name/he/hekatomb/package.nix
index 5fdd1e39c4c0..0647e9a26cba 100644
--- a/pkgs/by-name/he/hekatomb/package.nix
+++ b/pkgs/by-name/he/hekatomb/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "hekatomb";
   version = "1.5.14-unstable-2024-02-14";
   pyproject = true;
diff --git a/pkgs/by-name/he/hellmaker/package.nix b/pkgs/by-name/he/hellmaker/package.nix
index 4977b1a5610b..a8a6d6c1bbe8 100644
--- a/pkgs/by-name/he/hellmaker/package.nix
+++ b/pkgs/by-name/he/hellmaker/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "hellmaker";
   version = "0-unstable-2023-03-18";
 
diff --git a/pkgs/by-name/hf/hfsprogs/package.nix b/pkgs/by-name/hf/hfsprogs/package.nix
index 17b787b08b83..ea4399cb710d 100644
--- a/pkgs/by-name/hf/hfsprogs/package.nix
+++ b/pkgs/by-name/hf/hfsprogs/package.nix
@@ -6,7 +6,7 @@
   libuuid,
   openssl,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "hfsprogs";
   version = "627.40.1-linux";
 
diff --git a/pkgs/by-name/ho/holehe/package.nix b/pkgs/by-name/ho/holehe/package.nix
index 531ca97a2ffe..7ca26d2d10af 100644
--- a/pkgs/by-name/ho/holehe/package.nix
+++ b/pkgs/by-name/ho/holehe/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "holehe";
   version = "unstable-2023-05-18";
   format = "setuptools";
diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
index cd54cd4f060b..bf73eacc0d3a 100644
--- a/pkgs/by-name/ho/horcrux/package.nix
+++ b/pkgs/by-name/ho/horcrux/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "horcrux";
   version = "0.3-unstable-2023-09-19";
 
diff --git a/pkgs/by-name/ho/horizon-eda/package.nix b/pkgs/by-name/ho/horizon-eda/package.nix
index 069adb345593..dcea3c1cddf0 100644
--- a/pkgs/by-name/ho/horizon-eda/package.nix
+++ b/pkgs/by-name/ho/horizon-eda/package.nix
@@ -11,7 +11,7 @@
 let
   base = callPackage ./base.nix { };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   inherit (base)
     pname
     version
diff --git a/pkgs/by-name/ho/hosts-bl/package.nix b/pkgs/by-name/ho/hosts-bl/package.nix
index c7b06afecd17..21b5001ae63c 100644
--- a/pkgs/by-name/ho/hosts-bl/package.nix
+++ b/pkgs/by-name/ho/hosts-bl/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "hosts-bl";
   version = "0-unstable-2024-11-17";
 
diff --git a/pkgs/by-name/ho/hover/package.nix b/pkgs/by-name/ho/hover/package.nix
index 04e4ce63dab0..c02e12b7ad75 100644
--- a/pkgs/by-name/ho/hover/package.nix
+++ b/pkgs/by-name/ho/hover/package.nix
@@ -33,7 +33,7 @@ let
     libglvnd.dev
     xorgproto
   ];
-  hover = buildGoModule rec {
+  hover = buildGoModule {
     inherit pname version;
 
     meta = with lib; {
diff --git a/pkgs/by-name/hp/hping/package.nix b/pkgs/by-name/hp/hping/package.nix
index aaab4c013910..2872c3d1df34 100644
--- a/pkgs/by-name/hp/hping/package.nix
+++ b/pkgs/by-name/hp/hping/package.nix
@@ -8,7 +8,7 @@
   tcl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "hping";
   version = "2014-12-26";
 
diff --git a/pkgs/by-name/ht/httperf/package.nix b/pkgs/by-name/ht/httperf/package.nix
index 76ad527211dd..64a47ff2e76a 100644
--- a/pkgs/by-name/ht/httperf/package.nix
+++ b/pkgs/by-name/ht/httperf/package.nix
@@ -6,7 +6,7 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "httperf";
   version = "0.9.1";
 
diff --git a/pkgs/by-name/ht/httptunnel/package.nix b/pkgs/by-name/ht/httptunnel/package.nix
index e45744a9997e..6400f5b199e1 100644
--- a/pkgs/by-name/ht/httptunnel/package.nix
+++ b/pkgs/by-name/ht/httptunnel/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "3.3-unstable-2023-05-08";
   pname = "httptunnel";
 
diff --git a/pkgs/by-name/ic/icon-lang/package.nix b/pkgs/by-name/ic/icon-lang/package.nix
index c637f8489441..7753f9f97db7 100644
--- a/pkgs/by-name/ic/icon-lang/package.nix
+++ b/pkgs/by-name/ic/icon-lang/package.nix
@@ -7,7 +7,7 @@
   withGraphics ? true,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "icon-lang";
   version = "unstable-2020-02-05";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/if/ifm/package.nix b/pkgs/by-name/if/ifm/package.nix
index 2d723a74dd4c..8b86542027f4 100644
--- a/pkgs/by-name/if/ifm/package.nix
+++ b/pkgs/by-name/if/ifm/package.nix
@@ -10,7 +10,7 @@
   tk,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ifm";
   version = "2015-11-08";
 
diff --git a/pkgs/by-name/il/ilmbase/package.nix b/pkgs/by-name/il/ilmbase/package.nix
index 747d8c451b9e..400eec45f1a8 100644
--- a/pkgs/by-name/il/ilmbase/package.nix
+++ b/pkgs/by-name/il/ilmbase/package.nix
@@ -6,7 +6,7 @@
   openexr,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ilmbase";
   version = lib.getVersion openexr;
 
diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
index 13b8a1fc4152..dda4ed55adae 100644
--- a/pkgs/by-name/im/immersed/linux.nix
+++ b/pkgs/by-name/im/immersed/linux.nix
@@ -19,7 +19,7 @@ let
   };
 in
 
-appimageTools.wrapAppImage rec {
+appimageTools.wrapAppImage {
   inherit pname version meta;
   src = src';
 
diff --git a/pkgs/by-name/im/imnodes/package.nix b/pkgs/by-name/im/imnodes/package.nix
index 5559524a10d5..7179cfe3fbaf 100644
--- a/pkgs/by-name/im/imnodes/package.nix
+++ b/pkgs/by-name/im/imnodes/package.nix
@@ -11,7 +11,7 @@
   withExamples ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "imnodes";
   version = "unstable-2024-03-12";
   outputs = [
diff --git a/pkgs/by-name/im/implot/demos/default.nix b/pkgs/by-name/im/implot/demos/default.nix
index 677448924dee..00bd02f69ed4 100644
--- a/pkgs/by-name/im/implot/demos/default.nix
+++ b/pkgs/by-name/im/implot/demos/default.nix
@@ -16,7 +16,7 @@
   curl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "implot-demos";
   version = "unstable-2023-08-20";
 
diff --git a/pkgs/by-name/in/inav-blackbox-tools/package.nix b/pkgs/by-name/in/inav-blackbox-tools/package.nix
index a9e042b0186a..d314a0f72c63 100644
--- a/pkgs/by-name/in/inav-blackbox-tools/package.nix
+++ b/pkgs/by-name/in/inav-blackbox-tools/package.nix
@@ -6,7 +6,7 @@
   cairo,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "inav-blackbox-tools";
   version = "unstable-2021-04-22";
 
diff --git a/pkgs/by-name/in/inklingreader/package.nix b/pkgs/by-name/in/inklingreader/package.nix
index e4ba8a252cde..c89c3c7b4e4c 100644
--- a/pkgs/by-name/in/inklingreader/package.nix
+++ b/pkgs/by-name/in/inklingreader/package.nix
@@ -9,7 +9,7 @@
   libusb1,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "inklingreader";
   version = "unstable-2017-09-07";
 
diff --git a/pkgs/by-name/in/inormalize/package.nix b/pkgs/by-name/in/inormalize/package.nix
index c79bb69b020d..f087fe12eb7d 100644
--- a/pkgs/by-name/in/inormalize/package.nix
+++ b/pkgs/by-name/in/inormalize/package.nix
@@ -9,7 +9,7 @@
   ebtks,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "inormalize";
   version = "unstable-2014-10-21";
 
diff --git a/pkgs/by-name/io/iodash/package.nix b/pkgs/by-name/io/iodash/package.nix
index cc17be915bc8..4855a1712b48 100644
--- a/pkgs/by-name/io/iodash/package.nix
+++ b/pkgs/by-name/io/iodash/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "iodash";
   version = "0.1.7";
 
diff --git a/pkgs/by-name/io/iotools/package.nix b/pkgs/by-name/io/iotools/package.nix
index 66da362cc56a..7e71c12153bd 100644
--- a/pkgs/by-name/io/iotools/package.nix
+++ b/pkgs/by-name/io/iotools/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "iotools";
   version = "unstable-2017-12-11";
 
diff --git a/pkgs/by-name/ip/ipfetch/package.nix b/pkgs/by-name/ip/ipfetch/package.nix
index 7f1e0fea425c..f460823f74b6 100644
--- a/pkgs/by-name/ip/ipfetch/package.nix
+++ b/pkgs/by-name/ip/ipfetch/package.nix
@@ -7,7 +7,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ipfetch";
   version = "unstable-2024-02-02";
 
diff --git a/pkgs/by-name/ip/ipu6-camera-bins/package.nix b/pkgs/by-name/ip/ipu6-camera-bins/package.nix
index e7ad1ff71a15..c06ca49216c8 100644
--- a/pkgs/by-name/ip/ipu6-camera-bins/package.nix
+++ b/pkgs/by-name/ip/ipu6-camera-bins/package.nix
@@ -7,7 +7,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation (finalAttrs: rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ipu6-camera-bins";
   version = "unstable-2024-09-27";
 
diff --git a/pkgs/by-name/it/itm-tools/package.nix b/pkgs/by-name/it/itm-tools/package.nix
index 95132ab2d607..b3ed52d63f4e 100644
--- a/pkgs/by-name/it/itm-tools/package.nix
+++ b/pkgs/by-name/it/itm-tools/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "itm-tools";
   version = "unstable-2019-11-15";
 
diff --git a/pkgs/by-name/ja/jack_capture/package.nix b/pkgs/by-name/ja/jack_capture/package.nix
index c4fa4d5a0a85..6dc085a27a6b 100644
--- a/pkgs/by-name/ja/jack_capture/package.nix
+++ b/pkgs/by-name/ja/jack_capture/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "jack_capture";
   version = "0.9.73.2023-01-04";
 
diff --git a/pkgs/by-name/ja/java-language-server/package.nix b/pkgs/by-name/ja/java-language-server/package.nix
index afba2f5446f6..e21bc9d6ca9c 100644
--- a/pkgs/by-name/ja/java-language-server/package.nix
+++ b/pkgs/by-name/ja/java-language-server/package.nix
@@ -18,7 +18,7 @@ let
     else
       throw "unsupported platform";
 in
-maven.buildMavenPackage rec {
+maven.buildMavenPackage {
   pname = "java-language-server";
   version = "0.2.46";
 
diff --git a/pkgs/by-name/jo/job-security/package.nix b/pkgs/by-name/jo/job-security/package.nix
index dfb096fb51c3..7c9896445a42 100644
--- a/pkgs/by-name/jo/job-security/package.nix
+++ b/pkgs/by-name/jo/job-security/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "job-security";
   version = "0-unstable-2024-04-07";
 
diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index 305bb32f1696..70a88da1b7c4 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -23,7 +23,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "john";
   version = "rolling-2404";
 
diff --git a/pkgs/by-name/jo/joomscan/package.nix b/pkgs/by-name/jo/joomscan/package.nix
index ef63eb8a4e6e..e9007c83699d 100644
--- a/pkgs/by-name/jo/joomscan/package.nix
+++ b/pkgs/by-name/jo/joomscan/package.nix
@@ -14,7 +14,7 @@ let
     ]
   );
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "joomscan";
   version = "unstable-2021-06-08";
 
diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
index 4d111b4d015d..9e5134bc9ec0 100644
--- a/pkgs/by-name/jo/josm/package.nix
+++ b/pkgs/by-name/jo/josm/package.nix
@@ -28,7 +28,7 @@ let
     "--add-exports=java.desktop/com.sun.imageio.spi=ALL-UNNAMED"
   ];
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   inherit pname version;
 
   dontUnpack = true;
diff --git a/pkgs/by-name/jo/journaldriver/package.nix b/pkgs/by-name/jo/journaldriver/package.nix
index 7c35b17a672c..d69c1dc59e5c 100644
--- a/pkgs/by-name/jo/journaldriver/package.nix
+++ b/pkgs/by-name/jo/journaldriver/package.nix
@@ -7,7 +7,7 @@
   systemd,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "journaldriver";
   version = "5656.0.0";
   useFetchCargoVendor = true;
diff --git a/pkgs/by-name/jo/joycond/package.nix b/pkgs/by-name/jo/joycond/package.nix
index f73c944a039f..423bbe13b668 100644
--- a/pkgs/by-name/jo/joycond/package.nix
+++ b/pkgs/by-name/jo/joycond/package.nix
@@ -9,7 +9,7 @@
   acl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "joycond";
   version = "unstable-2021-07-30";
 
diff --git a/pkgs/by-name/jo/joypixels/package.nix b/pkgs/by-name/jo/joypixels/package.nix
index a10092eecd57..ad73a78cf2c1 100644
--- a/pkgs/by-name/jo/joypixels/package.nix
+++ b/pkgs/by-name/jo/joypixels/package.nix
@@ -17,7 +17,7 @@ let
         fontFile = "JoyPixels-SBIX.ttf";
       };
     }
-    .${kernel.name} or rec {
+    .${kernel.name} or {
       systemTag = "nixos";
       capitalized = "NixOS";
       fontFile = "joypixels-android.ttf";
diff --git a/pkgs/by-name/jp/jpegrescan/package.nix b/pkgs/by-name/jp/jpegrescan/package.nix
index 00c189f90616..042a84684bcb 100644
--- a/pkgs/by-name/jp/jpegrescan/package.nix
+++ b/pkgs/by-name/jp/jpegrescan/package.nix
@@ -8,7 +8,7 @@
   libjpeg_original,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "jpegrescan";
   version = "unstable-2019-03-27";
 
diff --git a/pkgs/by-name/js/jshon/package.nix b/pkgs/by-name/js/jshon/package.nix
index db2b8c6574ab..b207f856a36c 100644
--- a/pkgs/by-name/js/jshon/package.nix
+++ b/pkgs/by-name/js/jshon/package.nix
@@ -6,7 +6,7 @@
   jansson,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "jshon";
   version = "20170302";
 
diff --git a/pkgs/by-name/js/jsluice/package.nix b/pkgs/by-name/js/jsluice/package.nix
index 635004f8640e..400dd14959b4 100644
--- a/pkgs/by-name/js/jsluice/package.nix
+++ b/pkgs/by-name/js/jsluice/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "jsluice";
   version = "unstable-2023-06-23";
 
diff --git a/pkgs/by-name/js/jstest-gtk/package.nix b/pkgs/by-name/js/jstest-gtk/package.nix
index ddfa7f71c78d..1e84825b98f3 100644
--- a/pkgs/by-name/js/jstest-gtk/package.nix
+++ b/pkgs/by-name/js/jstest-gtk/package.nix
@@ -9,7 +9,7 @@
   xorg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "jstest-gtk";
   version = "2018-07-10";
 
diff --git a/pkgs/by-name/ju/justify/package.nix b/pkgs/by-name/ju/justify/package.nix
index 9e2aea2025e6..e17af0d5bcee 100644
--- a/pkgs/by-name/ju/justify/package.nix
+++ b/pkgs/by-name/ju/justify/package.nix
@@ -5,7 +5,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "justify";
   version = "unstable-2022-03-19";
 
diff --git a/pkgs/by-name/ka/kazam/package.nix b/pkgs/by-name/ka/kazam/package.nix
index ad4c7a7dcc4d..bc27946cf461 100644
--- a/pkgs/by-name/ka/kazam/package.nix
+++ b/pkgs/by-name/ka/kazam/package.nix
@@ -16,7 +16,7 @@
   libgudev,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "kazam";
   version = "unstable-2021-06-22";
 
diff --git a/pkgs/by-name/kd/kde-gruvbox/package.nix b/pkgs/by-name/kd/kde-gruvbox/package.nix
index ad72f265c8a9..85bdee6dbed4 100644
--- a/pkgs/by-name/kd/kde-gruvbox/package.nix
+++ b/pkgs/by-name/kd/kde-gruvbox/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "kde-gruvbox";
   version = "unstable-2015-08-09";
 
diff --git a/pkgs/by-name/ke/kepler/package.nix b/pkgs/by-name/ke/kepler/package.nix
index 6cf6cb302cfd..845e6fff4ce3 100644
--- a/pkgs/by-name/ke/kepler/package.nix
+++ b/pkgs/by-name/ke/kepler/package.nix
@@ -10,7 +10,7 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "kepler";
   version = "unstable-2023-07-19";
 
diff --git a/pkgs/by-name/ke/keyleds/package.nix b/pkgs/by-name/ke/keyleds/package.nix
index 0597a47e6c5a..f29637f71734 100644
--- a/pkgs/by-name/ke/keyleds/package.nix
+++ b/pkgs/by-name/ke/keyleds/package.nix
@@ -13,7 +13,7 @@
   udev,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "keyleds";
   version = "unstable-2021-04-08";
 
diff --git a/pkgs/by-name/ki/kikoplay/qhttpengine.nix b/pkgs/by-name/ki/kikoplay/qhttpengine.nix
index 3f1afdcab6c4..56afd494dcf0 100644
--- a/pkgs/by-name/ki/kikoplay/qhttpengine.nix
+++ b/pkgs/by-name/ki/kikoplay/qhttpengine.nix
@@ -5,7 +5,7 @@
   cmake,
   qt5,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "qhttpengine";
   version = "0-unstable-2018-03-22";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/ki/kile-wl/package.nix b/pkgs/by-name/ki/kile-wl/package.nix
index a5f05c473f38..a321e00486b8 100644
--- a/pkgs/by-name/ki/kile-wl/package.nix
+++ b/pkgs/by-name/ki/kile-wl/package.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitLab, unstableGitUpdater, rustPlatform }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "kile-wl";
   version = "2.1-unstable-2023-07-23";
 
diff --git a/pkgs/by-name/ki/kinect-audio-setup/package.nix b/pkgs/by-name/ki/kinect-audio-setup/package.nix
index cf4f9a0ada0b..a814e57e5a61 100644
--- a/pkgs/by-name/ki/kinect-audio-setup/package.nix
+++ b/pkgs/by-name/ki/kinect-audio-setup/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   version = "0.5";
 
   # This is an MSI or CAB file
-  FIRMWARE = requireFile rec {
+  FIRMWARE = requireFile {
     name = "UACFirmware";
     sha256 = "08a2vpgd061cmc6h3h8i6qj3sjvjr1fwcnwccwywqypz3icn8xw1";
     message = ''
diff --git a/pkgs/by-name/km/kminion/package.nix b/pkgs/by-name/km/kminion/package.nix
index 671aa6b5d174..fa00cdfb8df4 100644
--- a/pkgs/by-name/km/kminion/package.nix
+++ b/pkgs/by-name/km/kminion/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "kafka-minion";
   version = "2.2.7";
 
diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index 45bac330bbc9..b0d67da025c6 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -19,7 +19,7 @@
   check,
   buildPackages,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "kmscon";
   version = "9.0.0-unstable-2025-01-09";
 
diff --git a/pkgs/by-name/ko/koodousfinder/package.nix b/pkgs/by-name/ko/koodousfinder/package.nix
index 805677898470..0d201df1c7f1 100644
--- a/pkgs/by-name/ko/koodousfinder/package.nix
+++ b/pkgs/by-name/ko/koodousfinder/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "koodousfinder";
   version = "0.1.0";
   pyproject = true;
diff --git a/pkgs/by-name/kr/krun/package.nix b/pkgs/by-name/kr/krun/package.nix
index 94e2c92f9929..fa17064e39e4 100644
--- a/pkgs/by-name/kr/krun/package.nix
+++ b/pkgs/by-name/kr/krun/package.nix
@@ -12,7 +12,7 @@
   withSommelier ? false,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "krun";
   version = "0-unstable-2024-06-18";
 
diff --git a/pkgs/by-name/l2/l2md/package.nix b/pkgs/by-name/l2/l2md/package.nix
index 7313907924f2..bdf8207e19bb 100644
--- a/pkgs/by-name/l2/l2md/package.nix
+++ b/pkgs/by-name/l2/l2md/package.nix
@@ -5,7 +5,7 @@
   libgit2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "l2md";
   version = "unstable-2021-10-27";
 
diff --git a/pkgs/by-name/la/labwc-gtktheme/package.nix b/pkgs/by-name/la/labwc-gtktheme/package.nix
index 629db2c391fa..caca1ad26c97 100644
--- a/pkgs/by-name/la/labwc-gtktheme/package.nix
+++ b/pkgs/by-name/la/labwc-gtktheme/package.nix
@@ -8,7 +8,7 @@
   unstableGitUpdater,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "labwc-gtktheme";
   version = "0-unstable-2025-02-11";
   pyproject = false;
diff --git a/pkgs/by-name/la/lambda-lisp/package.nix b/pkgs/by-name/la/lambda-lisp/package.nix
index 82cbd9212933..4e85a12169f0 100644
--- a/pkgs/by-name/la/lambda-lisp/package.nix
+++ b/pkgs/by-name/la/lambda-lisp/package.nix
@@ -15,7 +15,7 @@ let
   stdenv = gccStdenv;
   s = import ./sources.nix { inherit fetchurl fetchFromGitHub; };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lambda-lisp-blc";
   version = s.lambdaLispVersion;
   src = s.src;
diff --git a/pkgs/by-name/la/lazpaint/package.nix b/pkgs/by-name/la/lazpaint/package.nix
index 42ef5257a83d..60e11d903094 100644
--- a/pkgs/by-name/la/lazpaint/package.nix
+++ b/pkgs/by-name/la/lazpaint/package.nix
@@ -24,7 +24,7 @@ let
     hash = "sha256-5L05eGVN+xncd0/0XLFN6EL2ux4aAOsiU0BMoy0dKgg=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lazpaint";
   version = "7.2.2-unstable-2024-01-23";
 
diff --git a/pkgs/by-name/le/leanify/package.nix b/pkgs/by-name/le/leanify/package.nix
index ad63f4492b0e..e54f4bc74686 100644
--- a/pkgs/by-name/le/leanify/package.nix
+++ b/pkgs/by-name/le/leanify/package.nix
@@ -5,7 +5,7 @@
   libiconv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "leanify";
   version = "unstable-2023-12-17";
 
diff --git a/pkgs/by-name/le/leddy/package.nix b/pkgs/by-name/le/leddy/package.nix
index 5c5ec39ece45..f46dafeba08f 100644
--- a/pkgs/by-name/le/leddy/package.nix
+++ b/pkgs/by-name/le/leddy/package.nix
@@ -7,7 +7,7 @@
   udev,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "leddy";
   version = "0.1.0-unstable-2024-10-15";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/le/lepton/package.nix b/pkgs/by-name/le/lepton/package.nix
index ba48910df32e..2da51c154b67 100644
--- a/pkgs/by-name/le/lepton/package.nix
+++ b/pkgs/by-name/le/lepton/package.nix
@@ -7,7 +7,7 @@
   glibc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "2019-08-20";
   pname = "lepton-unstable";
 
diff --git a/pkgs/by-name/le/lexend/package.nix b/pkgs/by-name/le/lexend/package.nix
index 6fef657f0774..14523b359293 100644
--- a/pkgs/by-name/le/lexend/package.nix
+++ b/pkgs/by-name/le/lexend/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "lexend";
   version = "0.pre+date=2022-09-22";
 
diff --git a/pkgs/by-name/li/libamplsolver/package.nix b/pkgs/by-name/li/libamplsolver/package.nix
index d6a3e0a35682..e83085570eba 100644
--- a/pkgs/by-name/li/libamplsolver/package.nix
+++ b/pkgs/by-name/li/libamplsolver/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libamplsolver";
   version = "20211109";
 
diff --git a/pkgs/by-name/li/libcupsfilters/package.nix b/pkgs/by-name/li/libcupsfilters/package.nix
index 4b57f20db1c2..65a4d293d91a 100644
--- a/pkgs/by-name/li/libcupsfilters/package.nix
+++ b/pkgs/by-name/li/libcupsfilters/package.nix
@@ -20,7 +20,7 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libcupsfilters";
   version = "2.1.1";
 
diff --git a/pkgs/by-name/li/libdwarf/common.nix b/pkgs/by-name/li/libdwarf/common.nix
index 7206140b9db2..39abf711bbb0 100644
--- a/pkgs/by-name/li/libdwarf/common.nix
+++ b/pkgs/by-name/li/libdwarf/common.nix
@@ -9,7 +9,7 @@
   knownVulnerabilities,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libdwarf";
   inherit version;
 
diff --git a/pkgs/by-name/li/liberation-circuit/package.nix b/pkgs/by-name/li/liberation-circuit/package.nix
index 55083ad46f4f..356fbb3c5d60 100644
--- a/pkgs/by-name/li/liberation-circuit/package.nix
+++ b/pkgs/by-name/li/liberation-circuit/package.nix
@@ -8,7 +8,7 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "liberation-circuit";
   version = "1.3-unstable-2022-01-02";
 
diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
index c625eed3b4fd..eda5731f57ba 100644
--- a/pkgs/by-name/li/libftdi1/package.nix
+++ b/pkgs/by-name/li/libftdi1/package.nix
@@ -21,7 +21,7 @@ let
   inherit (lib) optionals optionalString;
   onOff = a: if a then "ON" else "OFF";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libftdi";
   version = "1.5-unstable-2023-12-21";
 
diff --git a/pkgs/by-name/li/libixp/package.nix b/pkgs/by-name/li/libixp/package.nix
index be0cee4aff59..e59c2de778d2 100644
--- a/pkgs/by-name/li/libixp/package.nix
+++ b/pkgs/by-name/li/libixp/package.nix
@@ -6,7 +6,7 @@
   txt2tags,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libixp";
   version = "unstable-2022-04-04";
 
diff --git a/pkgs/by-name/li/libnghttp2_asio/package.nix b/pkgs/by-name/li/libnghttp2_asio/package.nix
index a303b43b8438..74e2ec56c6bb 100644
--- a/pkgs/by-name/li/libnghttp2_asio/package.nix
+++ b/pkgs/by-name/li/libnghttp2_asio/package.nix
@@ -8,7 +8,7 @@
   boost,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libnghttp2_asio";
   version = "unstable-2022-08-11";
 
diff --git a/pkgs/by-name/li/libopenglrecorder/package.nix b/pkgs/by-name/li/libopenglrecorder/package.nix
index 8074cc066d74..fd33a57d9103 100644
--- a/pkgs/by-name/li/libopenglrecorder/package.nix
+++ b/pkgs/by-name/li/libopenglrecorder/package.nix
@@ -12,7 +12,7 @@
   libvorbis,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libopenglrecorder";
   version = "unstable-2020-08-13";
 
diff --git a/pkgs/by-name/li/libraspberrypi/package.nix b/pkgs/by-name/li/libraspberrypi/package.nix
index 3d66848f1773..e24284439ca8 100644
--- a/pkgs/by-name/li/libraspberrypi/package.nix
+++ b/pkgs/by-name/li/libraspberrypi/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libraspberrypi";
   version = "unstable-2022-06-16";
 
diff --git a/pkgs/by-name/li/librclone/package.nix b/pkgs/by-name/li/librclone/package.nix
index 3a526a83cae1..9bec78f80a8b 100644
--- a/pkgs/by-name/li/librclone/package.nix
+++ b/pkgs/by-name/li/librclone/package.nix
@@ -8,7 +8,7 @@
 let
   ext = stdenv.hostPlatform.extensions.sharedLibrary;
 in
-buildGoModule rec {
+buildGoModule {
   pname = "librclone";
   inherit (rclone) version src vendorHash;
 
diff --git a/pkgs/by-name/li/libredirect/package.nix b/pkgs/by-name/li/libredirect/package.nix
index a19d7151dd56..e770a4209bd5 100644
--- a/pkgs/by-name/li/libredirect/package.nix
+++ b/pkgs/by-name/li/libredirect/package.nix
@@ -23,7 +23,7 @@ if stdenv.hostPlatform.isStatic then
     work on static builds where dynamic loader is not used.
   ''
 else
-  stdenv.mkDerivation rec {
+  stdenv.mkDerivation {
     pname = "libredirect";
     version = "0";
 
diff --git a/pkgs/by-name/li/libsegfault/package.nix b/pkgs/by-name/li/libsegfault/package.nix
index 89c493c5a1a3..bcf95e1df5e4 100644
--- a/pkgs/by-name/li/libsegfault/package.nix
+++ b/pkgs/by-name/li/libsegfault/package.nix
@@ -9,7 +9,7 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libsegfault";
   version = "0-unstable-2022-11-13";
 
diff --git a/pkgs/by-name/li/libsigrokdecode/package.nix b/pkgs/by-name/li/libsigrokdecode/package.nix
index a6f0c2645677..c81b18fecc2b 100644
--- a/pkgs/by-name/li/libsigrokdecode/package.nix
+++ b/pkgs/by-name/li/libsigrokdecode/package.nix
@@ -10,7 +10,7 @@
   libxcrypt,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libsigrokdecode";
   version = "0.5.3-unstable-2024-10-01";
 
diff --git a/pkgs/by-name/li/libtsm/package.nix b/pkgs/by-name/li/libtsm/package.nix
index c67ff95e8034..df7e70171bec 100644
--- a/pkgs/by-name/li/libtsm/package.nix
+++ b/pkgs/by-name/li/libtsm/package.nix
@@ -7,7 +7,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libtsm";
   version = "4.0.2-unstable-2023-12-24";
 
diff --git a/pkgs/by-name/li/libui-ng/package.nix b/pkgs/by-name/li/libui-ng/package.nix
index 8ee0a8c796ac..411692458805 100644
--- a/pkgs/by-name/li/libui-ng/package.nix
+++ b/pkgs/by-name/li/libui-ng/package.nix
@@ -11,7 +11,7 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libui-ng";
   version = "4.1-unstable-2024-12-14";
 
diff --git a/pkgs/by-name/li/libuvc/package.nix b/pkgs/by-name/li/libuvc/package.nix
index 25f28de83b3f..2d8a99191471 100644
--- a/pkgs/by-name/li/libuvc/package.nix
+++ b/pkgs/by-name/li/libuvc/package.nix
@@ -7,7 +7,7 @@
   libusb1,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libuvc";
   version = "unstable-2020-11-29";
 
diff --git a/pkgs/by-name/li/libvdwxc/package.nix b/pkgs/by-name/li/libvdwxc/package.nix
index 593b188f7860..4703fc9a4a6d 100644
--- a/pkgs/by-name/li/libvdwxc/package.nix
+++ b/pkgs/by-name/li/libvdwxc/package.nix
@@ -8,7 +8,7 @@
   mpi,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libvdwxc";
   # Stable version has non-working MPI detection.
   version = "unstable-24.02.2020";
diff --git a/pkgs/by-name/li/libyafaray/package.nix b/pkgs/by-name/li/libyafaray/package.nix
index fbd13a7cada7..3f6ba6312623 100644
--- a/pkgs/by-name/li/libyafaray/package.nix
+++ b/pkgs/by-name/li/libyafaray/package.nix
@@ -17,7 +17,7 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libyafaray";
   version = "unstable-2022-09-17";
 
diff --git a/pkgs/by-name/li/libyuv/package.nix b/pkgs/by-name/li/libyuv/package.nix
index 67d4bd43720f..549d4853f1f9 100644
--- a/pkgs/by-name/li/libyuv/package.nix
+++ b/pkgs/by-name/li/libyuv/package.nix
@@ -6,7 +6,7 @@
   libjpeg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libyuv";
   version = "1787"; # Defined in: include/libyuv/version.h
 
diff --git a/pkgs/by-name/li/libzra/package.nix b/pkgs/by-name/li/libzra/package.nix
index eff23c6b539f..28c58d47187a 100644
--- a/pkgs/by-name/li/libzra/package.nix
+++ b/pkgs/by-name/li/libzra/package.nix
@@ -5,7 +5,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libzra";
   version = "unstable-2020-09-11";
 
diff --git a/pkgs/by-name/li/lifelines/package.nix b/pkgs/by-name/li/lifelines/package.nix
index 0dbbc0bd24e6..a1014564ef0f 100644
--- a/pkgs/by-name/li/lifelines/package.nix
+++ b/pkgs/by-name/li/lifelines/package.nix
@@ -11,7 +11,7 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lifelines";
   version = "unstable-2019-05-07";
 
diff --git a/pkgs/by-name/li/lightdm-mobile-greeter/package.nix b/pkgs/by-name/li/lightdm-mobile-greeter/package.nix
index 51a917c47e0b..1d2942906bdb 100644
--- a/pkgs/by-name/li/lightdm-mobile-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-mobile-greeter/package.nix
@@ -10,7 +10,7 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "lightdm-mobile-greeter";
   version = "2022-10-30";
 
diff --git a/pkgs/by-name/li/litemdview/package.nix b/pkgs/by-name/li/litemdview/package.nix
index a5dfff322b10..a425d597c3e5 100644
--- a/pkgs/by-name/li/litemdview/package.nix
+++ b/pkgs/by-name/li/litemdview/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "litemdview";
   # litemdview -v
   version = "0.0.32";
diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
index e680cb7e25b0..605e2331209b 100644
--- a/pkgs/by-name/lo/lovely-injector/package.nix
+++ b/pkgs/by-name/lo/lovely-injector/package.nix
@@ -12,7 +12,7 @@ let
     hash = "sha256-fzkuuu6pmvqeJa7qlX8jhtCLC4oYRLUm1hqHTRiYEX8=";
   };
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "lovely-injector";
   inherit version;
   src = lovelyInjector;
diff --git a/pkgs/by-name/ls/lsirec/package.nix b/pkgs/by-name/ls/lsirec/package.nix
index dddd828d4069..14f18fbd0a38 100644
--- a/pkgs/by-name/ls/lsirec/package.nix
+++ b/pkgs/by-name/ls/lsirec/package.nix
@@ -5,7 +5,7 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lsirec";
   version = "unstable-2019-03-03";
 
diff --git a/pkgs/by-name/ls/lssecret/package.nix b/pkgs/by-name/ls/lssecret/package.nix
index 16c14eb2d44a..76097c930bad 100644
--- a/pkgs/by-name/ls/lssecret/package.nix
+++ b/pkgs/by-name/ls/lssecret/package.nix
@@ -6,7 +6,7 @@
   libsecret,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lssecret";
   version = "unstable-2022-12-02";
 
diff --git a/pkgs/by-name/lt/ltrace/package.nix b/pkgs/by-name/lt/ltrace/package.nix
index 0ef345ac3e8f..80a3321e7542 100644
--- a/pkgs/by-name/lt/ltrace/package.nix
+++ b/pkgs/by-name/lt/ltrace/package.nix
@@ -8,7 +8,7 @@
   elfutils,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ltrace";
   version = "0.7.91";
 
diff --git a/pkgs/by-name/lu/lukesmithxyz-st/package.nix b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
index b4320fbfd81f..d6b91a1c9713 100644
--- a/pkgs/by-name/lu/lukesmithxyz-st/package.nix
+++ b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
@@ -11,7 +11,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lukesmithxyz-st";
   version = "0.pre+unstable=2021-08-10";
 
diff --git a/pkgs/by-name/lv/lv/package.nix b/pkgs/by-name/lv/lv/package.nix
index 18d25c1ab89e..59882b5a78a2 100644
--- a/pkgs/by-name/lv/lv/package.nix
+++ b/pkgs/by-name/lv/lv/package.nix
@@ -7,7 +7,7 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lv";
   version = "4.51-unstable-2020-08-03";
 
diff --git a/pkgs/by-name/ma/mac-fdisk/package.nix b/pkgs/by-name/ma/mac-fdisk/package.nix
index a6e8775e7763..975241b5d60c 100644
--- a/pkgs/by-name/ma/mac-fdisk/package.nix
+++ b/pkgs/by-name/ma/mac-fdisk/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mac-fdisk";
   version = "0.1.16";
 
diff --git a/pkgs/by-name/ma/manrope/package.nix b/pkgs/by-name/ma/manrope/package.nix
index f88082819f07..aa61acc65408 100644
--- a/pkgs/by-name/ma/manrope/package.nix
+++ b/pkgs/by-name/ma/manrope/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "manrope";
   version = "4.505";
 
diff --git a/pkgs/by-name/ma/marl/package.nix b/pkgs/by-name/ma/marl/package.nix
index 0a32ea8070ad..ae5e576bc9c7 100644
--- a/pkgs/by-name/ma/marl/package.nix
+++ b/pkgs/by-name/ma/marl/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "marl";
   version = "1.0.0"; # Based on marl's CHANGES.md
 
diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
index 9eccec1c343b..4058ad479b72 100644
--- a/pkgs/by-name/ma/materia-theme-transparent/package.nix
+++ b/pkgs/by-name/ma/materia-theme-transparent/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   materia-theme,
 }:
-materia-theme.overrideAttrs (oldAttrs: rec {
+materia-theme.overrideAttrs (oldAttrs: {
   pname = "materia-theme-transparent";
   version = "0-unstable-2021-03-22";
 
diff --git a/pkgs/by-name/mc/mceinject/package.nix b/pkgs/by-name/mc/mceinject/package.nix
index 136ce9487cc3..8065813c450a 100644
--- a/pkgs/by-name/mc/mceinject/package.nix
+++ b/pkgs/by-name/mc/mceinject/package.nix
@@ -6,7 +6,7 @@
   flex,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mceinject";
   version = "unstable-2013-01-19";
 
diff --git a/pkgs/by-name/md/mdbook-cmdrun/package.nix b/pkgs/by-name/md/mdbook-cmdrun/package.nix
index 0e325f1e512b..7c85da2d485a 100644
--- a/pkgs/by-name/md/mdbook-cmdrun/package.nix
+++ b/pkgs/by-name/md/mdbook-cmdrun/package.nix
@@ -8,7 +8,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "mdbook-cmdrun";
   version = "0.6.0-unstable-2024-04-15";
 
diff --git a/pkgs/by-name/md/mdbook-man/package.nix b/pkgs/by-name/md/mdbook-man/package.nix
index 29d6b9412929..95d443d72192 100644
--- a/pkgs/by-name/md/mdbook-man/package.nix
+++ b/pkgs/by-name/md/mdbook-man/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "mdbook-man";
   version = "unstable-2022-11-05";
 
diff --git a/pkgs/by-name/md/mdslides/package.nix b/pkgs/by-name/md/mdslides/package.nix
index d33233718e01..af79bde33f18 100644
--- a/pkgs/by-name/md/mdslides/package.nix
+++ b/pkgs/by-name/md/mdslides/package.nix
@@ -4,7 +4,7 @@
   python3Packages,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "mdslides";
   version = "unstable-2022-12-15";
 
diff --git a/pkgs/by-name/me/memtest86-efi/package.nix b/pkgs/by-name/me/memtest86-efi/package.nix
index ff8704515ffa..9023cbb58f5a 100644
--- a/pkgs/by-name/me/memtest86-efi/package.nix
+++ b/pkgs/by-name/me/memtest86-efi/package.nix
@@ -7,7 +7,7 @@
   mtools,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "memtest86-efi";
   version = "9.3.1000";
 
diff --git a/pkgs/by-name/me/meslo-lgs-nf/package.nix b/pkgs/by-name/me/meslo-lgs-nf/package.nix
index 7e6b554455ee..eeffbbb6e4cb 100644
--- a/pkgs/by-name/me/meslo-lgs-nf/package.nix
+++ b/pkgs/by-name/me/meslo-lgs-nf/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "meslo-lgs-nf";
   version = "unstable-2023-04-03";
 
diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
index 1e24670f019d..f9232b849ae1 100644
--- a/pkgs/by-name/me/metadata/package.nix
+++ b/pkgs/by-name/me/metadata/package.nix
@@ -9,7 +9,7 @@
   installShellFiles,
   asciidoc,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "metadata";
   version = "0.1.9";
 
diff --git a/pkgs/by-name/me/metapixel/package.nix b/pkgs/by-name/me/metapixel/package.nix
index 500bc8868295..7bdd859af933 100644
--- a/pkgs/by-name/me/metapixel/package.nix
+++ b/pkgs/by-name/me/metapixel/package.nix
@@ -9,7 +9,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "metapixel";
   version = "1.0.2";
 
diff --git a/pkgs/by-name/mi/mictray/package.nix b/pkgs/by-name/mi/mictray/package.nix
index b8d1112eee2d..f0d7239718a8 100644
--- a/pkgs/by-name/mi/mictray/package.nix
+++ b/pkgs/by-name/mi/mictray/package.nix
@@ -13,7 +13,7 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mictray";
   version = "0.2.5";
 
diff --git a/pkgs/by-name/mi/miniscript/package.nix b/pkgs/by-name/mi/miniscript/package.nix
index 3d9d4a086c17..ea401018f8d2 100644
--- a/pkgs/by-name/mi/miniscript/package.nix
+++ b/pkgs/by-name/mi/miniscript/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "miniscript";
   version = "unstable-2023-03-16";
 
diff --git a/pkgs/by-name/mi/mint-cursor-themes/package.nix b/pkgs/by-name/mi/mint-cursor-themes/package.nix
index c4b7c47fd13d..78a15f53ce74 100644
--- a/pkgs/by-name/mi/mint-cursor-themes/package.nix
+++ b/pkgs/by-name/mi/mint-cursor-themes/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "mint-cursor-themes";
   version = "1.0.2";
 
diff --git a/pkgs/by-name/mi/mint-l-icons/package.nix b/pkgs/by-name/mi/mint-l-icons/package.nix
index 38775dbb30ac..f5e6deb2aa57 100644
--- a/pkgs/by-name/mi/mint-l-icons/package.nix
+++ b/pkgs/by-name/mi/mint-l-icons/package.nix
@@ -8,7 +8,7 @@
   gtk3,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "mint-l-icons";
   version = "1.7.4";
 
diff --git a/pkgs/by-name/mm/mmark/package.nix b/pkgs/by-name/mm/mmark/package.nix
index 1c2c7c85f626..b0861971367e 100644
--- a/pkgs/by-name/mm/mmark/package.nix
+++ b/pkgs/by-name/mm/mmark/package.nix
@@ -6,7 +6,7 @@
   mmark,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "mmark";
   version = "2.2.32";
 
diff --git a/pkgs/by-name/mm/mmh/package.nix b/pkgs/by-name/mm/mmh/package.nix
index 81a34a381ef0..7f9e04b2de40 100644
--- a/pkgs/by-name/mm/mmh/package.nix
+++ b/pkgs/by-name/mm/mmh/package.nix
@@ -9,7 +9,7 @@
 let
   rev = "b17ea39dc17e5514f33b3f5c34ede92bd16e208c";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mmh";
   version = "unstable-2020-08-21";
 
diff --git a/pkgs/by-name/mm/mmsd/package.nix b/pkgs/by-name/mm/mmsd/package.nix
index fe594fa66203..f52ebf4cdcef 100644
--- a/pkgs/by-name/mm/mmsd/package.nix
+++ b/pkgs/by-name/mm/mmsd/package.nix
@@ -8,7 +8,7 @@
   dbus,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mmsd";
   version = "unstable-2019-07-15";
 
diff --git a/pkgs/by-name/mn/mni_autoreg/package.nix b/pkgs/by-name/mn/mni_autoreg/package.nix
index 533aaef8dede..9d89a6eeff0c 100644
--- a/pkgs/by-name/mn/mni_autoreg/package.nix
+++ b/pkgs/by-name/mn/mni_autoreg/package.nix
@@ -8,7 +8,7 @@
   libminc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mni_autoreg";
   version = "unstable-2022-05-20";
 
diff --git a/pkgs/by-name/mn/mnist/package.nix b/pkgs/by-name/mn/mnist/package.nix
index 5a54f6403c6a..e57c151b49d5 100644
--- a/pkgs/by-name/mn/mnist/package.nix
+++ b/pkgs/by-name/mn/mnist/package.nix
@@ -23,7 +23,7 @@ let
     };
   };
 in
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "mnist";
   version = "2018-11-16";
   installPhase = ''
diff --git a/pkgs/by-name/mo/mod-arpeggiator-lv2/package.nix b/pkgs/by-name/mo/mod-arpeggiator-lv2/package.nix
index 9f6b2f08197d..d57a42afc345 100644
--- a/pkgs/by-name/mo/mod-arpeggiator-lv2/package.nix
+++ b/pkgs/by-name/mo/mod-arpeggiator-lv2/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
 
   pname = "mod-arpeggiator-lv2";
   version = "unstable-2021-11-09";
diff --git a/pkgs/by-name/mo/modd/package.nix b/pkgs/by-name/mo/modd/package.nix
index 28c631528d7b..4fbd8979740a 100644
--- a/pkgs/by-name/mo/modd/package.nix
+++ b/pkgs/by-name/mo/modd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "modd";
   version = "unstable-2021-12-15";
 
diff --git a/pkgs/by-name/mo/mojave-gtk-theme/package.nix b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
index 2f8c76af7f87..8cf39693599f 100644
--- a/pkgs/by-name/mo/mojave-gtk-theme/package.nix
+++ b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
@@ -72,7 +72,7 @@ lib.checkListOfEnum "${pname}: button size variants" [ "standard" "small" ] butt
   themeVariants
 
   stdenvNoCC.mkDerivation
-  rec {
+  {
     inherit pname version;
 
     srcs = [ main_src ] ++ lib.optional wallpapers wallpapers_src;
diff --git a/pkgs/by-name/mo/moka-icon-theme/package.nix b/pkgs/by-name/mo/moka-icon-theme/package.nix
index e424156564af..6674b83bc204 100644
--- a/pkgs/by-name/mo/moka-icon-theme/package.nix
+++ b/pkgs/by-name/mo/moka-icon-theme/package.nix
@@ -11,7 +11,7 @@
   jdupes,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "moka-icon-theme";
   version = "unstable-2019-05-29";
 
diff --git a/pkgs/by-name/mo/molly-brown/package.nix b/pkgs/by-name/mo/molly-brown/package.nix
index 642d873f9c15..6e1770104d47 100644
--- a/pkgs/by-name/mo/molly-brown/package.nix
+++ b/pkgs/by-name/mo/molly-brown/package.nix
@@ -5,7 +5,7 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "molly-brown";
   version = "unstable-2023-02-10";
 
diff --git a/pkgs/by-name/mo/mons/package.nix b/pkgs/by-name/mo/mons/package.nix
index 387edcf3d7c4..fc4216878a46 100644
--- a/pkgs/by-name/mo/mons/package.nix
+++ b/pkgs/by-name/mo/mons/package.nix
@@ -11,7 +11,7 @@
   xrandr,
 }:
 
-resholve.mkDerivation rec {
+resholve.mkDerivation {
   pname = "mons";
   version = "unstable-2020-03-20";
 
diff --git a/pkgs/by-name/mo/mooSpace/package.nix b/pkgs/by-name/mo/mooSpace/package.nix
index 564179bade49..db167f0e8e2b 100644
--- a/pkgs/by-name/mo/mooSpace/package.nix
+++ b/pkgs/by-name/mo/mooSpace/package.nix
@@ -5,7 +5,7 @@
   faust2jaqt,
   faust2lv2,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mooSpace";
   version = "unstable-2020-06-10";
 
diff --git a/pkgs/by-name/mp/mpfshell/package.nix b/pkgs/by-name/mp/mpfshell/package.nix
index 7e4bbdf740ab..5b0ef4f8d699 100644
--- a/pkgs/by-name/mp/mpfshell/package.nix
+++ b/pkgs/by-name/mp/mpfshell/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage {
   pname = "mpfshell-unstable";
   version = "2020-04-11";
 
diff --git a/pkgs/by-name/mp/mph_2b_damase/package.nix b/pkgs/by-name/mp/mph_2b_damase/package.nix
index bc66982256ff..a06c04533ff4 100644
--- a/pkgs/by-name/mp/mph_2b_damase/package.nix
+++ b/pkgs/by-name/mp/mph_2b_damase/package.nix
@@ -1,6 +1,6 @@
 { stdenvNoCC, fetchzip }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "mph-2b-damase";
   version = "2";
 
diff --git a/pkgs/by-name/mr/mrsh/package.nix b/pkgs/by-name/mr/mrsh/package.nix
index b8363b117b14..166da7bf10bf 100644
--- a/pkgs/by-name/mr/mrsh/package.nix
+++ b/pkgs/by-name/mr/mrsh/package.nix
@@ -8,7 +8,7 @@
   readline,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mrsh-unstable";
   version = "2021-01-10";
 
diff --git a/pkgs/by-name/ms/msldapdump/package.nix b/pkgs/by-name/ms/msldapdump/package.nix
index c038dd027ee7..71571ab3171f 100644
--- a/pkgs/by-name/ms/msldapdump/package.nix
+++ b/pkgs/by-name/ms/msldapdump/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "msldapdump";
   version = "unstable-2023-06-12";
   format = "other";
diff --git a/pkgs/by-name/mt/mtpaint/package.nix b/pkgs/by-name/mt/mtpaint/package.nix
index d783ae50f120..39de8758a54a 100644
--- a/pkgs/by-name/mt/mtpaint/package.nix
+++ b/pkgs/by-name/mt/mtpaint/package.nix
@@ -14,7 +14,7 @@
   gifsicle,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mtPaint";
   version = "3.50.01";
 
diff --git a/pkgs/by-name/mu/multipart-parser-c/package.nix b/pkgs/by-name/mu/multipart-parser-c/package.nix
index 31a0ad4dc4e5..5406e880379e 100644
--- a/pkgs/by-name/mu/multipart-parser-c/package.nix
+++ b/pkgs/by-name/mu/multipart-parser-c/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "multipart-parser-c";
   version = "unstable-2015-12-14";
 
diff --git a/pkgs/by-name/mu/muonlang/package.nix b/pkgs/by-name/mu/muonlang/package.nix
index 8fecf80a3ae1..0141d6dcc764 100644
--- a/pkgs/by-name/mu/muonlang/package.nix
+++ b/pkgs/by-name/mu/muonlang/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "muon";
   version = "2019-11-27";
 
diff --git a/pkgs/by-name/mv/mvebu64boot/package.nix b/pkgs/by-name/mv/mvebu64boot/package.nix
index 61fcad72b47d..e73152b363b7 100644
--- a/pkgs/by-name/mv/mvebu64boot/package.nix
+++ b/pkgs/by-name/mv/mvebu64boot/package.nix
@@ -5,7 +5,7 @@
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mvebu64boot";
   version = "unstable-2022-10-20";
 
diff --git a/pkgs/by-name/n3/n3/package.nix b/pkgs/by-name/n3/n3/package.nix
index 2f97d14b226d..4a2618fecfac 100644
--- a/pkgs/by-name/n3/n3/package.nix
+++ b/pkgs/by-name/n3/n3/package.nix
@@ -9,7 +9,7 @@
   ebtks,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "N3";
   version = "unstable-2018-08-09";
 
diff --git a/pkgs/by-name/nb/nbutools/package.nix b/pkgs/by-name/nb/nbutools/package.nix
index 36ad8bd11e2f..83993b160ea4 100644
--- a/pkgs/by-name/nb/nbutools/package.nix
+++ b/pkgs/by-name/nb/nbutools/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "nbutools";
   version = "unstable-2023-06-06";
   format = "setuptools";
diff --git a/pkgs/by-name/ne/neofetch/package.nix b/pkgs/by-name/ne/neofetch/package.nix
index d8e00c35c0b3..62d70f751447 100644
--- a/pkgs/by-name/ne/neofetch/package.nix
+++ b/pkgs/by-name/ne/neofetch/package.nix
@@ -10,7 +10,7 @@
   fetchpatch,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "neofetch";
   version = "unstable-2021-12-10";
 
diff --git a/pkgs/by-name/ne/networking-ts-cxx/package.nix b/pkgs/by-name/ne/networking-ts-cxx/package.nix
index 86b2b4f3e222..2abc08f86762 100644
--- a/pkgs/by-name/ne/networking-ts-cxx/package.nix
+++ b/pkgs/by-name/ne/networking-ts-cxx/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "networking-ts-cxx";
   version = "2019-02-27";
 
diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
index 86117c35fa38..a9399bb9bfbc 100644
--- a/pkgs/by-name/ne/nextpnr/package.nix
+++ b/pkgs/by-name/ne/nextpnr/package.nix
@@ -44,7 +44,7 @@ let
   };
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   inherit pname version;
 
   srcs = [
diff --git a/pkgs/by-name/ng/ngt/package.nix b/pkgs/by-name/ng/ngt/package.nix
index e8ecb466e141..44f3bb1d69e9 100644
--- a/pkgs/by-name/ng/ngt/package.nix
+++ b/pkgs/by-name/ng/ngt/package.nix
@@ -7,7 +7,7 @@
   enableAVX ? stdenv.hostPlatform.avxSupport,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "NGT";
   version = "1.12.3-alpha";
 
diff --git a/pkgs/by-name/ni/nix-binary-cache/package.nix b/pkgs/by-name/ni/nix-binary-cache/package.nix
index 68c7f15333d2..641b9650166f 100644
--- a/pkgs/by-name/ni/nix-binary-cache/package.nix
+++ b/pkgs/by-name/ni/nix-binary-cache/package.nix
@@ -12,7 +12,7 @@
   lighttpd,
   iproute2,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "2014-06-29-1";
   pname = "nix-binary-cache";
 
diff --git a/pkgs/by-name/nm/nmap-parse/package.nix b/pkgs/by-name/nm/nmap-parse/package.nix
index 5ff2677d3d77..8e4180dce494 100644
--- a/pkgs/by-name/nm/nmap-parse/package.nix
+++ b/pkgs/by-name/nm/nmap-parse/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "nmap-parse";
   version = "0-unstable-2022-09-26";
   format = "other";
diff --git a/pkgs/by-name/no/notifymuch/package.nix b/pkgs/by-name/no/notifymuch/package.nix
index 261dd74f0cb4..dbbe1aacc8f8 100644
--- a/pkgs/by-name/no/notifymuch/package.nix
+++ b/pkgs/by-name/no/notifymuch/package.nix
@@ -8,7 +8,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "notifymuch";
   version = "0.1";
   format = "setuptools";
diff --git a/pkgs/by-name/no/noto-fonts-monochrome-emoji/update.sh b/pkgs/by-name/no/noto-fonts-monochrome-emoji/update.sh
index 4141e68044f5..0ae7aa875cf6 100755
--- a/pkgs/by-name/no/noto-fonts-monochrome-emoji/update.sh
+++ b/pkgs/by-name/no/noto-fonts-monochrome-emoji/update.sh
@@ -12,7 +12,7 @@ git -C "$tmpdir" checkout main
 
 newrev=$(git -C "$tmpdir" rev-list -1 HEAD "ofl/notoemoji/*.ttf")
 newver=$(grep 'archive:' "$tmpdir/ofl/notoemoji/upstream.yaml" | grep -oP '(?<=v)[0-9]+\.[0-9]+')
-newhash=$(nix-prefetch "{ stdenv, fetchurl }: stdenv.mkDerivation rec {
+newhash=$(nix-prefetch "{ stdenv, fetchurl }: stdenv.mkDerivation {
   name = \"noto-fonts-cjk-serif\";
   src = fetchFromGitHub {
     owner = \"google\";
diff --git a/pkgs/by-name/np/np2kai/package.nix b/pkgs/by-name/np/np2kai/package.nix
index c1290bde9011..add57748df67 100644
--- a/pkgs/by-name/np/np2kai/package.nix
+++ b/pkgs/by-name/np/np2kai/package.nix
@@ -138,7 +138,7 @@ stdenv.mkDerivation rec {
   pname = "np2kai";
   version = "0.86rev22"; # update src.rev to commit rev accordingly
 
-  src = fetchFromGitHub rec {
+  src = fetchFromGitHub {
     owner = "AZO234";
     repo = "NP2kai";
     rev = "4a317747724669343e4c33ebdd34783fb7043221";
diff --git a/pkgs/by-name/nu/numix-gtk-theme/package.nix b/pkgs/by-name/nu/numix-gtk-theme/package.nix
index 9cd859e9906d..4985221ba319 100644
--- a/pkgs/by-name/nu/numix-gtk-theme/package.nix
+++ b/pkgs/by-name/nu/numix-gtk-theme/package.nix
@@ -10,7 +10,7 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "numix-gtk-theme";
   version = "unstable-2021-06-08";
 
diff --git a/pkgs/by-name/nx/nx2elf/package.nix b/pkgs/by-name/nx/nx2elf/package.nix
index b316eb36bf34..fc1b76529731 100644
--- a/pkgs/by-name/nx/nx2elf/package.nix
+++ b/pkgs/by-name/nx/nx2elf/package.nix
@@ -5,7 +5,7 @@
   lz4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "nx2elf";
   version = "unstable-2021-11-21";
 
diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 3085de0f0c64..d309a70f5feb 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -52,10 +52,10 @@ let
             build-system = [ self.setuptools ];
             doCheck = false; # DeprecationWarnings
           });
-          pytest-httpbin = super.pytest-httpbin.overridePythonAttrs (oldAttrs: rec {
+          pytest-httpbin = super.pytest-httpbin.overridePythonAttrs (oldAttrs: {
             doCheck = false; # fails in current overlay
           });
-          httpcore = super.httpcore.overridePythonAttrs (oldAttrs: rec {
+          httpcore = super.httpcore.overridePythonAttrs (oldAttrs: {
             doCheck = false; # fails in current overlay
           });
 
diff --git a/pkgs/by-name/of/offzip/package.nix b/pkgs/by-name/of/offzip/package.nix
index 6b422ff435e8..fe74861d1eb3 100644
--- a/pkgs/by-name/of/offzip/package.nix
+++ b/pkgs/by-name/of/offzip/package.nix
@@ -5,7 +5,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "offzip";
   version = "0.4.1";
 
diff --git a/pkgs/by-name/og/ogdf/package.nix b/pkgs/by-name/og/ogdf/package.nix
index cb253d068bf1..8fcb1db5a393 100644
--- a/pkgs/by-name/og/ogdf/package.nix
+++ b/pkgs/by-name/og/ogdf/package.nix
@@ -6,7 +6,7 @@
   doxygen,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ogdf";
   version = "2022.02";
 
diff --git a/pkgs/by-name/og/oguri/package.nix b/pkgs/by-name/og/oguri/package.nix
index 1caed4b3e4e6..057c3f8d2635 100644
--- a/pkgs/by-name/og/oguri/package.nix
+++ b/pkgs/by-name/og/oguri/package.nix
@@ -12,7 +12,7 @@
   wayland-scanner,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "oguri";
   version = "unstable-2020-12-19";
 
diff --git a/pkgs/by-name/om/omxplayer/package.nix b/pkgs/by-name/om/omxplayer/package.nix
index 9e6b000819d1..0515a9b5f203 100644
--- a/pkgs/by-name/om/omxplayer/package.nix
+++ b/pkgs/by-name/om/omxplayer/package.nix
@@ -73,7 +73,7 @@ let
     };
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "omxplayer";
   version = "unstable-2013-03-28";
 
diff --git a/pkgs/by-name/on/onagre/package.nix b/pkgs/by-name/on/onagre/package.nix
index df0eb8279079..4f6e8b16bf6d 100644
--- a/pkgs/by-name/on/onagre/package.nix
+++ b/pkgs/by-name/on/onagre/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "onagre";
   version = "1.1.1";
 
diff --git a/pkgs/by-name/on/onesixtyone/package.nix b/pkgs/by-name/on/onesixtyone/package.nix
index b1392e7b00f7..6584f6affb9c 100644
--- a/pkgs/by-name/on/onesixtyone/package.nix
+++ b/pkgs/by-name/on/onesixtyone/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "onesixtyone";
   version = "unstable-2019-12-26";
 
diff --git a/pkgs/by-name/oo/ookla-speedtest/package.nix b/pkgs/by-name/oo/ookla-speedtest/package.nix
index 95492effde55..83388bbb83d7 100644
--- a/pkgs/by-name/oo/ookla-speedtest/package.nix
+++ b/pkgs/by-name/oo/ookla-speedtest/package.nix
@@ -35,7 +35,7 @@ let
   };
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   inherit pname version;
 
   src =
diff --git a/pkgs/by-name/oo/ooklaserver/package.nix b/pkgs/by-name/oo/ooklaserver/package.nix
index 00cf271868b1..dcf20a3fedb2 100644
--- a/pkgs/by-name/oo/ooklaserver/package.nix
+++ b/pkgs/by-name/oo/ooklaserver/package.nix
@@ -18,7 +18,7 @@ let
     # OoklaServer-freebsd13_64.zip
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "2.11.1.2";
   pname = "ooklaserver";
 
diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
index ba22ae6b9e77..aec87ac14830 100644
--- a/pkgs/by-name/op/openclonk/package.nix
+++ b/pkgs/by-name/op/openclonk/package.nix
@@ -30,7 +30,7 @@ let
     sha256 = "1ckj0dlpp5zsnkbb5qxxfxpkiq76jj2fgj91fyf3ll7n0gbwcgw5";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "unstable-2023-10-30";
   pname = "openclonk";
 
diff --git a/pkgs/by-name/op/opencorsairlink/package.nix b/pkgs/by-name/op/opencorsairlink/package.nix
index d4add4a0e6f4..38a397e72065 100644
--- a/pkgs/by-name/op/opencorsairlink/package.nix
+++ b/pkgs/by-name/op/opencorsairlink/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "OpenCorsairLink";
   version = "unstable-2019-12-23";
 
diff --git a/pkgs/by-name/op/openscad-lsp/package.nix b/pkgs/by-name/op/openscad-lsp/package.nix
index 931a9b38e62e..d81a0e9ed106 100644
--- a/pkgs/by-name/op/openscad-lsp/package.nix
+++ b/pkgs/by-name/op/openscad-lsp/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "openscad-lsp";
   version = "1.2.5";
 
diff --git a/pkgs/by-name/op/openzwave/package.nix b/pkgs/by-name/op/openzwave/package.nix
index f7a1a9a04967..ef6c038c74bc 100644
--- a/pkgs/by-name/op/openzwave/package.nix
+++ b/pkgs/by-name/op/openzwave/package.nix
@@ -11,7 +11,7 @@
   systemd,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "openzwave";
   version = "1.6-unstable-2022-11-17";
 
diff --git a/pkgs/by-name/or/orz/package.nix b/pkgs/by-name/or/orz/package.nix
index d29a891692ce..5115830ddc56 100644
--- a/pkgs/by-name/or/orz/package.nix
+++ b/pkgs/by-name/or/orz/package.nix
@@ -5,7 +5,7 @@
   rust-cbindgen,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "orz";
   version = "1.6.2-unstable-2024-11-08";
 
diff --git a/pkgs/by-name/ow/owl/package.nix b/pkgs/by-name/ow/owl/package.nix
index 73f4755972df..f93d89892291 100644
--- a/pkgs/by-name/ow/owl/package.nix
+++ b/pkgs/by-name/ow/owl/package.nix
@@ -8,7 +8,7 @@
   libpcap,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "owl";
   version = "unstable-2022-01-30";
 
diff --git a/pkgs/by-name/ox/oxygenfonts/package.nix b/pkgs/by-name/ox/oxygenfonts/package.nix
index 8a076cccd841..8d162c7fcb5b 100644
--- a/pkgs/by-name/ox/oxygenfonts/package.nix
+++ b/pkgs/by-name/ox/oxygenfonts/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "oxygenfonts";
   version = "20160824";
 
diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
index aaa9908feea4..62722592062d 100644
--- a/pkgs/by-name/p3/p3x-onenote/package.nix
+++ b/pkgs/by-name/p3/p3x-onenote/package.nix
@@ -35,7 +35,7 @@ let
     inherit pname version src;
   };
 in
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
diff --git a/pkgs/by-name/pa/packetdrill/package.nix b/pkgs/by-name/pa/packetdrill/package.nix
index 824f93e4d48c..4b414c467211 100644
--- a/pkgs/by-name/pa/packetdrill/package.nix
+++ b/pkgs/by-name/pa/packetdrill/package.nix
@@ -8,7 +8,7 @@
   cmake,
   libpcap,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "packetdrill";
   version = "unstable-2020-08-22";
 
diff --git a/pkgs/by-name/pa/padbuster/package.nix b/pkgs/by-name/pa/padbuster/package.nix
index 8c45cbf26d9c..cf3edf672b58 100644
--- a/pkgs/by-name/pa/padbuster/package.nix
+++ b/pkgs/by-name/pa/padbuster/package.nix
@@ -5,7 +5,7 @@
   perl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "padbuster";
   version = "0.3.3";
 
diff --git a/pkgs/by-name/pa/pam_pgsql/package.nix b/pkgs/by-name/pa/pam_pgsql/package.nix
index 80a136311e2e..ef1edab6f03d 100644
--- a/pkgs/by-name/pa/pam_pgsql/package.nix
+++ b/pkgs/by-name/pa/pam_pgsql/package.nix
@@ -10,7 +10,7 @@
   libxcrypt,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pam_pgsql";
   version = "unstable-2020-05-05";
 
diff --git a/pkgs/by-name/pa/pam_ussh/package.nix b/pkgs/by-name/pa/pam_ussh/package.nix
index cf97026aba39..7d1b0e8806fb 100644
--- a/pkgs/by-name/pa/pam_ussh/package.nix
+++ b/pkgs/by-name/pa/pam_ussh/package.nix
@@ -6,7 +6,7 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "pam_ussh";
   version = "unstable-20210615";
 
diff --git a/pkgs/by-name/pa/paper-icon-theme/package.nix b/pkgs/by-name/pa/paper-icon-theme/package.nix
index e16e3ea2652c..384a12b65c1d 100644
--- a/pkgs/by-name/pa/paper-icon-theme/package.nix
+++ b/pkgs/by-name/pa/paper-icon-theme/package.nix
@@ -11,7 +11,7 @@
   jdupes,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "paper-icon-theme";
   version = "unstable-2020-03-12";
 
diff --git a/pkgs/by-name/pa/paperview/package.nix b/pkgs/by-name/pa/paperview/package.nix
index 58673594ae1b..390d31038250 100644
--- a/pkgs/by-name/pa/paperview/package.nix
+++ b/pkgs/by-name/pa/paperview/package.nix
@@ -6,7 +6,7 @@
   SDL2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "paperview";
   version = "unstable-2020-09-22";
 
diff --git a/pkgs/by-name/pa/paratype-pt-mono/package.nix b/pkgs/by-name/pa/paratype-pt-mono/package.nix
index f42b680b174f..10c2c8ec3372 100644
--- a/pkgs/by-name/pa/paratype-pt-mono/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-mono/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "paratype-pt-mono";
   version = "2.005";
 
diff --git a/pkgs/by-name/pa/paratype-pt-sans/package.nix b/pkgs/by-name/pa/paratype-pt-sans/package.nix
index ee5dbaa08811..97e0d2fa4bf1 100644
--- a/pkgs/by-name/pa/paratype-pt-sans/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-sans/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "paratype-pt-sans";
   version = "2.005";
 
diff --git a/pkgs/by-name/pa/paratype-pt-serif/package.nix b/pkgs/by-name/pa/paratype-pt-serif/package.nix
index cd825742c71c..86732b19d737 100644
--- a/pkgs/by-name/pa/paratype-pt-serif/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-serif/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "paratype-pt-serif";
   version = "2.005";
 
diff --git a/pkgs/by-name/pa/parinfer-rust/package.nix b/pkgs/by-name/pa/parinfer-rust/package.nix
index f5e6cfb5bea6..556e4842cd2f 100644
--- a/pkgs/by-name/pa/parinfer-rust/package.nix
+++ b/pkgs/by-name/pa/parinfer-rust/package.nix
@@ -5,7 +5,7 @@
   llvmPackages,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "parinfer-rust";
   version = "0.4.3-unstable-2024-05-07";
 
diff --git a/pkgs/by-name/pa/pass-secret-service/package.nix b/pkgs/by-name/pa/pass-secret-service/package.nix
index 6d86978faba4..9525232213a0 100644
--- a/pkgs/by-name/pa/pass-secret-service/package.nix
+++ b/pkgs/by-name/pa/pass-secret-service/package.nix
@@ -8,7 +8,7 @@
   nixosTests,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "pass-secret-service";
   # PyPI has old alpha version. Since then the project has switched from using a
   # seemingly abandoned D-Bus package pydbus and started using maintained
diff --git a/pkgs/by-name/pa/passmark-performancetest/package.nix b/pkgs/by-name/pa/passmark-performancetest/package.nix
index 61dddca41964..0f2b3b7a2c55 100644
--- a/pkgs/by-name/pa/passmark-performancetest/package.nix
+++ b/pkgs/by-name/pa/passmark-performancetest/package.nix
@@ -23,7 +23,7 @@ let
     };
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "11.0.1002";
   pname = "passmark-performancetest";
 
diff --git a/pkgs/by-name/pc/pcalc/package.nix b/pkgs/by-name/pc/pcalc/package.nix
index 77251404bba4..1c0078912467 100644
--- a/pkgs/by-name/pc/pcalc/package.nix
+++ b/pkgs/by-name/pc/pcalc/package.nix
@@ -6,7 +6,7 @@
   flex,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pcalc";
   version = "20181202";
 
diff --git a/pkgs/by-name/pc/pcimem/package.nix b/pkgs/by-name/pc/pcimem/package.nix
index 8b502ca1f921..f3d0cae49440 100644
--- a/pkgs/by-name/pc/pcimem/package.nix
+++ b/pkgs/by-name/pc/pcimem/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pcimem";
   version = "unstable-2018-08-29";
 
diff --git a/pkgs/by-name/pd/pdf2odt/package.nix b/pkgs/by-name/pd/pdf2odt/package.nix
index 408fe656a35e..5a83db69f76e 100644
--- a/pkgs/by-name/pd/pdf2odt/package.nix
+++ b/pkgs/by-name/pd/pdf2odt/package.nix
@@ -14,7 +14,7 @@
   findutils,
 }:
 
-resholve.mkDerivation rec {
+resholve.mkDerivation {
   pname = "pdf2odt";
   version = "20220827";
 
diff --git a/pkgs/by-name/pe/pell/package.nix b/pkgs/by-name/pe/pell/package.nix
index 15bd3be5171d..dcd2932abea8 100644
--- a/pkgs/by-name/pe/pell/package.nix
+++ b/pkgs/by-name/pe/pell/package.nix
@@ -7,7 +7,7 @@
   libnotify,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pell";
   version = "0.0.4";
 
diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index 439536cc6cae..01f7ae149eee 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -18,7 +18,7 @@ let
     hash = "sha256-PhacBegQDwWZqZeoZjoLR4akhVV3QrSPr1KflCuied0=";
   };
 in
-buildBazelPackage rec {
+buildBazelPackage {
   pname = "perf_data_converter";
   version = "0-unstable-2024-10-14";
 
diff --git a/pkgs/by-name/pg/pgmanage/package.nix b/pkgs/by-name/pg/pgmanage/package.nix
index b4ee14fa0c12..801c4bd00f64 100644
--- a/pkgs/by-name/pg/pgmanage/package.nix
+++ b/pkgs/by-name/pg/pgmanage/package.nix
@@ -6,7 +6,7 @@
   openssl,
   nixosTests,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pgmanage";
   # The last release 11.0.1 from 2018 fails the NixOS test
   # probably because of PostgreSQL-12 incompatibility.
diff --git a/pkgs/by-name/ph/photon-rss/package.nix b/pkgs/by-name/ph/photon-rss/package.nix
index cb613b044a81..c49cfd150096 100644
--- a/pkgs/by-name/ph/photon-rss/package.nix
+++ b/pkgs/by-name/ph/photon-rss/package.nix
@@ -5,7 +5,7 @@
   xorg,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "photon";
   version = "unstable-2022-01-11";
 
diff --git a/pkgs/by-name/pi/pianobar/package.nix b/pkgs/by-name/pi/pianobar/package.nix
index 58a93296f57d..cb1ad273571c 100644
--- a/pkgs/by-name/pi/pianobar/package.nix
+++ b/pkgs/by-name/pi/pianobar/package.nix
@@ -10,7 +10,7 @@
   curl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pianobar";
   version = "2022.04.01-unstable-2024-08-16";
 
diff --git a/pkgs/by-name/pi/picoprobe-udev-rules/package.nix b/pkgs/by-name/pi/picoprobe-udev-rules/package.nix
index 4f4c16a5fd1f..61c4a515c700 100644
--- a/pkgs/by-name/pi/picoprobe-udev-rules/package.nix
+++ b/pkgs/by-name/pi/picoprobe-udev-rules/package.nix
@@ -8,7 +8,7 @@
 # In NixOS, simply add this package to services.udev.packages:
 #   services.udev.packages = [ pkgs.picoprobe-udev-rules ];
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "picoprobe-udev-rules";
   version = "unstable-2023-01-31";
 
diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix
index 65e51ef983cb..5b4c548fdf8b 100644
--- a/pkgs/by-name/pi/picoscope/package.nix
+++ b/pkgs/by-name/pi/picoscope/package.nix
@@ -43,7 +43,7 @@ let
       autoPatchelfHook,
       dpkg,
     }:
-    stdenv.mkDerivation rec {
+    stdenv.mkDerivation {
       pname = "libpicoipp";
       inherit (sources.libpicoipp) version;
       src = fetchurl { inherit (sources.libpicoipp) url sha256; };
diff --git a/pkgs/by-name/pi/piglit/package.nix b/pkgs/by-name/pi/piglit/package.nix
index 212e692062a0..68d8920d3fe1 100644
--- a/pkgs/by-name/pi/piglit/package.nix
+++ b/pkgs/by-name/pi/piglit/package.nix
@@ -20,7 +20,7 @@
   mesa,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "piglit";
   version = "unstable-2020-10-23";
 
diff --git a/pkgs/by-name/pi/pim6sd/package.nix b/pkgs/by-name/pi/pim6sd/package.nix
index de22a71526d8..7f5eadc10187 100644
--- a/pkgs/by-name/pi/pim6sd/package.nix
+++ b/pkgs/by-name/pi/pim6sd/package.nix
@@ -7,7 +7,7 @@
   flex,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pim6sd";
   version = "unstable-2019-05-31";
 
diff --git a/pkgs/by-name/pi/pinball/package.nix b/pkgs/by-name/pi/pinball/package.nix
index 125406ee9f9f..033ff886a733 100644
--- a/pkgs/by-name/pi/pinball/package.nix
+++ b/pkgs/by-name/pi/pinball/package.nix
@@ -12,7 +12,7 @@
   xorg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pinball";
   version = "0.3.20201218-unstable-2024-11-14";
 
diff --git a/pkgs/by-name/pi/pingus/package.nix b/pkgs/by-name/pi/pingus/package.nix
index 7695408eeaf6..f47e64d08b7f 100644
--- a/pkgs/by-name/pi/pingus/package.nix
+++ b/pkgs/by-name/pi/pingus/package.nix
@@ -14,7 +14,7 @@
   git,
   jsoncpp,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pingus";
   version = "unstable-0.7.6.0.20191104";
 
diff --git a/pkgs/by-name/pi/pitch-black/package.nix b/pkgs/by-name/pi/pitch-black/package.nix
index 4c5354729a71..08f3494551cd 100644
--- a/pkgs/by-name/pi/pitch-black/package.nix
+++ b/pkgs/by-name/pi/pitch-black/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "pitch-black";
   version = "unstable-2019-07-23";
 
diff --git a/pkgs/by-name/pk/pkgsite/package.nix b/pkgs/by-name/pk/pkgsite/package.nix
index 4a8ffb0bde41..6d9b4ea00a0a 100644
--- a/pkgs/by-name/pk/pkgsite/package.nix
+++ b/pkgs/by-name/pk/pkgsite/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "pkgsite";
   version = "0-unstable-2025-02-18";
 
diff --git a/pkgs/by-name/pl/play-with-mpv/package.nix b/pkgs/by-name/pl/play-with-mpv/package.nix
index 32fba102e680..acdf75416958 100644
--- a/pkgs/by-name/pl/play-with-mpv/package.nix
+++ b/pkgs/by-name/pl/play-with-mpv/package.nix
@@ -22,7 +22,7 @@ let
     doCheck = false;
   };
 in
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "play-with-mpv";
   version = "unstable-2021-04-02";
   format = "setuptools";
diff --git a/pkgs/by-name/pl/plistwatch/package.nix b/pkgs/by-name/pl/plistwatch/package.nix
index 691c164f6234..c9bf22d505c3 100644
--- a/pkgs/by-name/pl/plistwatch/package.nix
+++ b/pkgs/by-name/pl/plistwatch/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "plistwatch";
   version = "unstable-2023-06-22";
 
diff --git a/pkgs/by-name/pl/plujain-ramp/package.nix b/pkgs/by-name/pl/plujain-ramp/package.nix
index de8c14bf4032..f069ca260945 100644
--- a/pkgs/by-name/pl/plujain-ramp/package.nix
+++ b/pkgs/by-name/pl/plujain-ramp/package.nix
@@ -5,7 +5,7 @@
   lv2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "1.1.3";
   pname = "plujain-ramp";
 
diff --git a/pkgs/by-name/pn/pngloss/package.nix b/pkgs/by-name/pn/pngloss/package.nix
index ebf312c2e456..cbd911379799 100644
--- a/pkgs/by-name/pn/pngloss/package.nix
+++ b/pkgs/by-name/pn/pngloss/package.nix
@@ -7,7 +7,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pngloss";
   version = "unstable-2020-11-25";
 
diff --git a/pkgs/by-name/pn/pngout/package.nix b/pkgs/by-name/pn/pngout/package.nix
index ffe2f663501f..ca5d174b968b 100644
--- a/pkgs/by-name/pn/pngout/package.nix
+++ b/pkgs/by-name/pn/pngout/package.nix
@@ -45,7 +45,7 @@ let
         hash = "sha256-rDi7pvDeKQM96GZTjDr6ZDQTGbaVu+OI77xf2egw6Sg=";
       };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pngout";
   version = "20230322";
 
diff --git a/pkgs/by-name/po/pokemon-colorscripts-mac/package.nix b/pkgs/by-name/po/pokemon-colorscripts-mac/package.nix
index e9ce98fcfd1d..4bb318f26a71 100644
--- a/pkgs/by-name/po/pokemon-colorscripts-mac/package.nix
+++ b/pkgs/by-name/po/pokemon-colorscripts-mac/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pokemon-colorscripts-mac";
   version = "stable-2021-08-10";
 
diff --git a/pkgs/by-name/po/polenum/package.nix b/pkgs/by-name/po/polenum/package.nix
index 728b47ed4e8d..a4443f02e2de 100644
--- a/pkgs/by-name/po/polenum/package.nix
+++ b/pkgs/by-name/po/polenum/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "polenum";
   version = "1.6.1-unstable-2024-07-30";
   format = "other";
diff --git a/pkgs/by-name/po/pop-gtk-theme/package.nix b/pkgs/by-name/po/pop-gtk-theme/package.nix
index b8e34f536fab..ffcd53531128 100644
--- a/pkgs/by-name/po/pop-gtk-theme/package.nix
+++ b/pkgs/by-name/po/pop-gtk-theme/package.nix
@@ -14,7 +14,7 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pop-gtk-theme";
   version = "2021-08-19";
 
diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 22b46a8cb7bc..9956a2cff8f5 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -21,7 +21,7 @@ let
     hash = "sha256-d5XNfjDgtBkNkUMhShYTjKtMbwVa2tLXdvYi6sXQmIA=";
   };
 
-  portmod-rust = rustPlatform.buildRustPackage rec {
+  portmod-rust = rustPlatform.buildRustPackage {
     inherit src version;
     pname = "portmod-rust";
 
diff --git a/pkgs/by-name/po/potreeconverter/package.nix b/pkgs/by-name/po/potreeconverter/package.nix
index ce7a6452380c..467011890037 100644
--- a/pkgs/by-name/po/potreeconverter/package.nix
+++ b/pkgs/by-name/po/potreeconverter/package.nix
@@ -8,7 +8,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "PotreeConverter";
   version = "unstable-2023-02-27";
 
diff --git a/pkgs/by-name/pp/pprof/package.nix b/pkgs/by-name/pp/pprof/package.nix
index 4f279abc9be6..108d56b13186 100644
--- a/pkgs/by-name/pp/pprof/package.nix
+++ b/pkgs/by-name/pp/pprof/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "pprof";
   version = "0-unstable-2024-09-25";
 
diff --git a/pkgs/by-name/pr/prelink/package.nix b/pkgs/by-name/pr/prelink/package.nix
index a8f29b177541..b149e2e857f5 100644
--- a/pkgs/by-name/pr/prelink/package.nix
+++ b/pkgs/by-name/pr/prelink/package.nix
@@ -7,7 +7,7 @@
   libiberty,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "prelink";
   version = "unstable-2019-06-24";
 
diff --git a/pkgs/by-name/pr/present-cli/package.nix b/pkgs/by-name/pr/present-cli/package.nix
index d4e3610bf8ab..e165e1943736 100644
--- a/pkgs/by-name/pr/present-cli/package.nix
+++ b/pkgs/by-name/pr/present-cli/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "present";
   version = "0.2.3";
 
diff --git a/pkgs/by-name/pr/professor/package.nix b/pkgs/by-name/pr/professor/package.nix
index 79ae452d1da2..b207152bddc4 100644
--- a/pkgs/by-name/pr/professor/package.nix
+++ b/pkgs/by-name/pr/professor/package.nix
@@ -7,7 +7,7 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "professor";
   version = "2.4.2";
 
diff --git a/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix b/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix
index 1524f5ee3abf..0a791ed30dd9 100644
--- a/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-deluge-exporter/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "deluge-exporter";
   version = "2.4.0-unstable-2024-06-02";
 
diff --git a/pkgs/by-name/pr/prosody-filer/package.nix b/pkgs/by-name/pr/prosody-filer/package.nix
index 24abc41e7ee3..b92819c8f0dc 100644
--- a/pkgs/by-name/pr/prosody-filer/package.nix
+++ b/pkgs/by-name/pr/prosody-filer/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "prosody-filer";
   version = "unstable-2021-05-24";
 
diff --git a/pkgs/by-name/pr/protocol/package.nix b/pkgs/by-name/pr/protocol/package.nix
index 6d7995035875..238667b71d80 100644
--- a/pkgs/by-name/pr/protocol/package.nix
+++ b/pkgs/by-name/pr/protocol/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "protocol";
   version = "unstable-2019-03-28";
   format = "setuptools";
diff --git a/pkgs/by-name/pr/protoscope/package.nix b/pkgs/by-name/pr/protoscope/package.nix
index 68dee6d5f4c7..4d7da439f452 100644
--- a/pkgs/by-name/pr/protoscope/package.nix
+++ b/pkgs/by-name/pr/protoscope/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "protoscope";
   version = "unstable-2022-11-09";
 
diff --git a/pkgs/by-name/pt/ptouch-print/package.nix b/pkgs/by-name/pt/ptouch-print/package.nix
index 562e1ab7ad7e..be7a5665491c 100644
--- a/pkgs/by-name/pt/ptouch-print/package.nix
+++ b/pkgs/by-name/pt/ptouch-print/package.nix
@@ -13,7 +13,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ptouch-print";
   version = "1.5-unstable-2024-02-11";
 
diff --git a/pkgs/by-name/pu/pup/package.nix b/pkgs/by-name/pu/pup/package.nix
index 7ea3743527fe..90d8f6e07e66 100644
--- a/pkgs/by-name/pu/pup/package.nix
+++ b/pkgs/by-name/pu/pup/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "pup";
   version = "unstable-2022-03-06";
 
diff --git a/pkgs/by-name/pw/pwnat/package.nix b/pkgs/by-name/pw/pwnat/package.nix
index d6f9721ce901..5ff57a05fa45 100644
--- a/pkgs/by-name/pw/pwnat/package.nix
+++ b/pkgs/by-name/pw/pwnat/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pwnat";
   # Latest release has an annoying segmentation fault bug, see:
   # https://github.com/samyk/pwnat/pull/25 . Merging only #25 is impossible due
diff --git a/pkgs/by-name/px/pxz/package.nix b/pkgs/by-name/px/pxz/package.nix
index 3e33115975cb..7081821a1c40 100644
--- a/pkgs/by-name/px/pxz/package.nix
+++ b/pkgs/by-name/px/pxz/package.nix
@@ -7,7 +7,7 @@
   xz,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pxz";
   version = "4.999.9beta";
 
diff --git a/pkgs/by-name/py/pycdc/package.nix b/pkgs/by-name/py/pycdc/package.nix
index 718ea4eaa796..23ead849fc78 100644
--- a/pkgs/by-name/py/pycdc/package.nix
+++ b/pkgs/by-name/py/pycdc/package.nix
@@ -5,7 +5,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pycdc";
   version = "0-unstable-2024-10-13";
 
diff --git a/pkgs/by-name/py/python-cosmopolitan/package.nix b/pkgs/by-name/py/python-cosmopolitan/package.nix
index 8e24c7666805..a47eb667166e 100644
--- a/pkgs/by-name/py/python-cosmopolitan/package.nix
+++ b/pkgs/by-name/py/python-cosmopolitan/package.nix
@@ -6,7 +6,7 @@
   bintools-unwrapped,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "python-cosmopolitan";
   version = "3.6.14";
 
diff --git a/pkgs/by-name/qe/qemacs/package.nix b/pkgs/by-name/qe/qemacs/package.nix
index a745ea233978..06f00b4acc6d 100644
--- a/pkgs/by-name/qe/qemacs/package.nix
+++ b/pkgs/by-name/qe/qemacs/package.nix
@@ -12,7 +12,7 @@
   libpng,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "qemacs";
   version = "6.3.2";
 
diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index b85466eac548..26b95d70a082 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -79,7 +79,7 @@ let
   ) (lib.attrValues supportedDeviceIds);
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   inherit version;
   pname = "quartus-prime-lite-unwrapped";
 
diff --git a/pkgs/by-name/qu/quick-lint-js/package.nix b/pkgs/by-name/qu/quick-lint-js/package.nix
index 028a40cc96a8..b413e9d7e2ba 100644
--- a/pkgs/by-name/qu/quick-lint-js/package.nix
+++ b/pkgs/by-name/qu/quick-lint-js/package.nix
@@ -43,7 +43,7 @@ let
     '';
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "quick-lint-js";
   inherit version src;
 
diff --git a/pkgs/by-name/ra/rapidsvn/package.nix b/pkgs/by-name/ra/rapidsvn/package.nix
index 3d6e5a3c9e1b..e6d2b1f5ca8a 100644
--- a/pkgs/by-name/ra/rapidsvn/package.nix
+++ b/pkgs/by-name/ra/rapidsvn/package.nix
@@ -11,7 +11,7 @@
   darwin,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rapidsvn";
   version = "unstable-2021-08-02";
 
diff --git a/pkgs/by-name/ra/ratt/package.nix b/pkgs/by-name/ra/ratt/package.nix
index 442960f2db67..d572a044a789 100644
--- a/pkgs/by-name/ra/ratt/package.nix
+++ b/pkgs/by-name/ra/ratt/package.nix
@@ -5,7 +5,7 @@
   scdoc,
   installShellFiles,
 }:
-buildGoModule rec {
+buildGoModule {
   pname = "ratt";
   version = "0-unstable-2025-03-10";
 
diff --git a/pkgs/by-name/rc/rconc/package.nix b/pkgs/by-name/rc/rconc/package.nix
index 4631156682ac..5c2216142aa1 100644
--- a/pkgs/by-name/rc/rconc/package.nix
+++ b/pkgs/by-name/rc/rconc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   version = "0.1.4";
   pname = "rconc";
 
diff --git a/pkgs/by-name/rd/rdwatool/package.nix b/pkgs/by-name/rd/rdwatool/package.nix
index 5e783454a87f..b3de73c515fb 100644
--- a/pkgs/by-name/rd/rdwatool/package.nix
+++ b/pkgs/by-name/rd/rdwatool/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "rdwatool";
   version = "1.2-unstable-2023-11-27";
   pyproject = true;
diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index b7051d8ca90c..b026835b89cb 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -7,7 +7,7 @@
   libnsl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "re-Isearch";
   version = "unstable-2022-03-24";
 
diff --git a/pkgs/by-name/re/real_time_config_quick_scan/package.nix b/pkgs/by-name/re/real_time_config_quick_scan/package.nix
index 8d7846b90ab4..15ed416d18d3 100644
--- a/pkgs/by-name/re/real_time_config_quick_scan/package.nix
+++ b/pkgs/by-name/re/real_time_config_quick_scan/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "realTimeConfigQuickScan";
   version = "unstable-2020-07-23";
 
diff --git a/pkgs/by-name/re/reap/package.nix b/pkgs/by-name/re/reap/package.nix
index 4dfe7e175ea1..13d8cc8ffd8e 100644
--- a/pkgs/by-name/re/reap/package.nix
+++ b/pkgs/by-name/re/reap/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "reap";
   version = "0.3-unreleased";
 
diff --git a/pkgs/by-name/re/recastnavigation/package.nix b/pkgs/by-name/re/recastnavigation/package.nix
index eb291fdc1396..a4f6fc59b948 100644
--- a/pkgs/by-name/re/recastnavigation/package.nix
+++ b/pkgs/by-name/re/recastnavigation/package.nix
@@ -9,7 +9,7 @@
   catch,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "recastai";
   # use latest revision for the CMake build process and OpenMW
   # OpenMW use e75adf86f91eb3082220085e42dda62679f9a3ea
diff --git a/pkgs/by-name/re/reftools/package.nix b/pkgs/by-name/re/reftools/package.nix
index bb41cfea37a7..e3b7333d7358 100644
--- a/pkgs/by-name/re/reftools/package.nix
+++ b/pkgs/by-name/re/reftools/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "reftools";
   version = "unstable-2021-02-13";
 
diff --git a/pkgs/by-name/re/ren-find/package.nix b/pkgs/by-name/re/ren-find/package.nix
index 47cae71b89a2..ce96fb3bee8e 100644
--- a/pkgs/by-name/re/ren-find/package.nix
+++ b/pkgs/by-name/re/ren-find/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "ren-find";
   version = "0-unstable-2024-01-11";
 
diff --git a/pkgs/by-name/re/rep-grep/package.nix b/pkgs/by-name/re/rep-grep/package.nix
index a3503d4fc3cc..0842bb71b53d 100644
--- a/pkgs/by-name/re/rep-grep/package.nix
+++ b/pkgs/by-name/re/rep-grep/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "rep-grep";
   version = "0-unstable-2024-02-06";
 
diff --git a/pkgs/by-name/ri/rigsofrods-bin/package.nix b/pkgs/by-name/ri/rigsofrods-bin/package.nix
index 45ce5373184c..a6ec5384cfbf 100644
--- a/pkgs/by-name/ri/rigsofrods-bin/package.nix
+++ b/pkgs/by-name/ri/rigsofrods-bin/package.nix
@@ -14,7 +14,7 @@
   alsa-lib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rigsofrods-bin";
   version = "2022.12";
 
diff --git a/pkgs/by-name/ri/river-bnf/package.nix b/pkgs/by-name/ri/river-bnf/package.nix
index 0959f14d19f9..717c4d180276 100644
--- a/pkgs/by-name/ri/river-bnf/package.nix
+++ b/pkgs/by-name/ri/river-bnf/package.nix
@@ -7,7 +7,7 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "river-bnf";
   version = "0-unstable-2023-10-10";
 
diff --git a/pkgs/by-name/rm/rmfuse/package.nix b/pkgs/by-name/rm/rmfuse/package.nix
index 6ae5c1c1d042..25de3b42ca68 100644
--- a/pkgs/by-name/rm/rmfuse/package.nix
+++ b/pkgs/by-name/rm/rmfuse/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "rmfuse";
   version = "unstable-2021-06-06";
 
diff --git a/pkgs/by-name/ro/rofi-menugen/package.nix b/pkgs/by-name/ro/rofi-menugen/package.nix
index 925fc9ce1977..2a0ca66ff5b2 100644
--- a/pkgs/by-name/ro/rofi-menugen/package.nix
+++ b/pkgs/by-name/ro/rofi-menugen/package.nix
@@ -6,7 +6,7 @@
   gnused,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rofi-menugen";
   version = "unstable-2015-12-28";
 
diff --git a/pkgs/by-name/ro/rofi-top/package.nix b/pkgs/by-name/ro/rofi-top/package.nix
index 84d2264e0c18..357ce00497e1 100644
--- a/pkgs/by-name/ro/rofi-top/package.nix
+++ b/pkgs/by-name/ro/rofi-top/package.nix
@@ -12,7 +12,7 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rofi-top";
   version = "unstable-2017-10-16";
 
diff --git a/pkgs/by-name/ro/rolespec/package.nix b/pkgs/by-name/ro/rolespec/package.nix
index f6b12a6f788b..9960940f7a21 100644
--- a/pkgs/by-name/ro/rolespec/package.nix
+++ b/pkgs/by-name/ro/rolespec/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rolespec";
   version = "20161104";
 
diff --git a/pkgs/by-name/ro/rootbar/package.nix b/pkgs/by-name/ro/rootbar/package.nix
index 320c9b6db1a8..fdc02ac63b1e 100644
--- a/pkgs/by-name/ro/rootbar/package.nix
+++ b/pkgs/by-name/ro/rootbar/package.nix
@@ -12,7 +12,7 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rootbar";
   version = "unstable-2020-11-13";
 
diff --git a/pkgs/by-name/ro/rose-pine-icon-theme/package.nix b/pkgs/by-name/ro/rose-pine-icon-theme/package.nix
index b2aef432e2a9..45ea47cff29a 100644
--- a/pkgs/by-name/ro/rose-pine-icon-theme/package.nix
+++ b/pkgs/by-name/ro/rose-pine-icon-theme/package.nix
@@ -5,7 +5,7 @@
   gtk3,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "rose-pine-icon-theme";
   version = "unstable-2022-09-01";
 
diff --git a/pkgs/by-name/rp/rpiplay/package.nix b/pkgs/by-name/rp/rpiplay/package.nix
index dc43891fed88..c50b81566df2 100644
--- a/pkgs/by-name/rp/rpiplay/package.nix
+++ b/pkgs/by-name/rp/rpiplay/package.nix
@@ -13,7 +13,7 @@
   libplist,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rpiplay";
   version = "unstable-2021-06-14";
 
diff --git a/pkgs/by-name/rs/rss-bridge-cli/package.nix b/pkgs/by-name/rs/rss-bridge-cli/package.nix
index fff9a2e9665a..ba427f367ab3 100644
--- a/pkgs/by-name/rs/rss-bridge-cli/package.nix
+++ b/pkgs/by-name/rs/rss-bridge-cli/package.nix
@@ -26,7 +26,7 @@ in
 (writeShellScriptBin "rss-bridge-cli" ''
   ${phpBin} ${rss-bridge}/index.php "$@"
 '').overrideAttrs
-  (oldAttrs: rec {
+  (oldAttrs: {
     version = rss-bridge.version;
 
     meta = with lib; {
diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
index 1e761fe80619..e78a2dba0053 100644
--- a/pkgs/by-name/rt/rtkit/package.nix
+++ b/pkgs/by-name/rt/rtkit/package.nix
@@ -12,7 +12,7 @@
   systemd,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rtkit";
   version = "0.13";
 
diff --git a/pkgs/by-name/rt/rtlamr/package.nix b/pkgs/by-name/rt/rtlamr/package.nix
index 95e8bc9497ee..31d55264c0d0 100644
--- a/pkgs/by-name/rt/rtlamr/package.nix
+++ b/pkgs/by-name/rt/rtlamr/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "rtlamr";
   version = "0.9.3-unstable-2023-08-13";
 
diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 4411ebb39edc..d2a892bde048 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -17,7 +17,7 @@
   gitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "rakshasa-rtorrent";
   version = "0.15.1";
 
diff --git a/pkgs/by-name/ru/runiq/package.nix b/pkgs/by-name/ru/runiq/package.nix
index ba807d84b2ef..198d3041a849 100644
--- a/pkgs/by-name/ru/runiq/package.nix
+++ b/pkgs/by-name/ru/runiq/package.nix
@@ -6,7 +6,7 @@
   darwin,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "runiq";
   version = "2.0.0-unstable-2024-08-19";
 
diff --git a/pkgs/by-name/sa/salut/package.nix b/pkgs/by-name/sa/salut/package.nix
index 82d5d5960de0..8b016c1cde7f 100644
--- a/pkgs/by-name/sa/salut/package.nix
+++ b/pkgs/by-name/sa/salut/package.nix
@@ -8,7 +8,7 @@
   wayland,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "salut";
   version = "unstable-2022-12-17";
 
diff --git a/pkgs/by-name/sa/sarabun-font/package.nix b/pkgs/by-name/sa/sarabun-font/package.nix
index a92329c330b8..34b624bc8ebd 100644
--- a/pkgs/by-name/sa/sarabun-font/package.nix
+++ b/pkgs/by-name/sa/sarabun-font/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sarabun";
   version = "unstable-2018-08-24";
 
diff --git a/pkgs/by-name/sb/sblim-sfcc/package.nix b/pkgs/by-name/sb/sblim-sfcc/package.nix
index 99c566d8e073..21f7467a1c0e 100644
--- a/pkgs/by-name/sb/sblim-sfcc/package.nix
+++ b/pkgs/by-name/sb/sblim-sfcc/package.nix
@@ -6,7 +6,7 @@
   curl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sblim-sfcc";
   version = "2.2.8-unstable-2023-06-26";
 
diff --git a/pkgs/by-name/sc/sc68/package.nix b/pkgs/by-name/sc/sc68/package.nix
index 7a5f7e781ed1..6c83875c9fd2 100644
--- a/pkgs/by-name/sc/sc68/package.nix
+++ b/pkgs/by-name/sc/sc68/package.nix
@@ -13,7 +13,7 @@
   curl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sc68";
   version = "unstable-2022-11-24";
 
diff --git a/pkgs/by-name/sc/scheme-manpages/package.nix b/pkgs/by-name/sc/scheme-manpages/package.nix
index c4e9dfffe78c..a71097cbdf05 100644
--- a/pkgs/by-name/sc/scheme-manpages/package.nix
+++ b/pkgs/by-name/sc/scheme-manpages/package.nix
@@ -5,7 +5,7 @@
   unstableGitUpdater,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "scheme-manpages";
   version = "0-unstable-2024-02-11";
 
diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index 243f17def1f1..a89197a9eb0d 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -44,7 +44,7 @@ let
     mainProgram = "scilab";
   };
 
-  darwin = stdenv.mkDerivation rec {
+  darwin = stdenv.mkDerivation {
     inherit
       pname
       version
diff --git a/pkgs/by-name/sc/scitokens-cpp/package.nix b/pkgs/by-name/sc/scitokens-cpp/package.nix
index c46f9758890b..377e8a0fd1e3 100644
--- a/pkgs/by-name/sc/scitokens-cpp/package.nix
+++ b/pkgs/by-name/sc/scitokens-cpp/package.nix
@@ -10,7 +10,7 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "scitokens-cpp";
   version = "1.1.2";
 
diff --git a/pkgs/by-name/sc/sct/package.nix b/pkgs/by-name/sc/sct/package.nix
index 38bd267341b8..3ec751145421 100644
--- a/pkgs/by-name/sc/sct/package.nix
+++ b/pkgs/by-name/sc/sct/package.nix
@@ -7,7 +7,7 @@
   xorgproto,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sct";
   version = "0.5";
 
diff --git a/pkgs/by-name/sd/sd-mux-ctrl/package.nix b/pkgs/by-name/sd/sd-mux-ctrl/package.nix
index 1458f5635c15..8ba103931da7 100644
--- a/pkgs/by-name/sd/sd-mux-ctrl/package.nix
+++ b/pkgs/by-name/sd/sd-mux-ctrl/package.nix
@@ -9,7 +9,7 @@
   popt,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sd-mux-ctrl-unstable";
   version = "2020-02-17";
 
diff --git a/pkgs/by-name/se/seafile-server/libevhtp.nix b/pkgs/by-name/se/seafile-server/libevhtp.nix
index 8eb1b3e22ff5..9428ceac86ed 100644
--- a/pkgs/by-name/se/seafile-server/libevhtp.nix
+++ b/pkgs/by-name/se/seafile-server/libevhtp.nix
@@ -6,7 +6,7 @@
   libevent,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "libevhtp";
   version = "unstable-2021-04-28";
 
diff --git a/pkgs/by-name/sh/sharpsat-td/package.nix b/pkgs/by-name/sh/sharpsat-td/package.nix
index 22def84bfdf4..de08d6421010 100644
--- a/pkgs/by-name/sh/sharpsat-td/package.nix
+++ b/pkgs/by-name/sh/sharpsat-td/package.nix
@@ -24,7 +24,7 @@ let
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sharpsat-td";
   version = "unstable-2021-09-05";
 
diff --git a/pkgs/by-name/sh/shellnoob/package.nix b/pkgs/by-name/sh/shellnoob/package.nix
index 62cee5c9ea27..2ffd089acc0f 100644
--- a/pkgs/by-name/sh/shellnoob/package.nix
+++ b/pkgs/by-name/sh/shellnoob/package.nix
@@ -5,7 +5,7 @@
   python3,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "shellnoob";
   version = "unstable-2022-03-16";
 
diff --git a/pkgs/by-name/sh/shittier/package.nix b/pkgs/by-name/sh/shittier/package.nix
index 97cdc57b046a..aad30ea0ad26 100644
--- a/pkgs/by-name/sh/shittier/package.nix
+++ b/pkgs/by-name/sh/shittier/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage {
   pname = "shittier";
   # No tagged release on GitHub yet
   # Commit corresponds to release tagged as 0.1.1 on [npm](https://www.npmjs.com/package/shittier)
diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
index ee374f835169..6b74bde75e0f 100644
--- a/pkgs/by-name/si/sieve-editor-gui/package.nix
+++ b/pkgs/by-name/si/sieve-editor-gui/package.nix
@@ -8,7 +8,7 @@
   makeDesktopItem,
   copyDesktopItems,
 }:
-buildNpmPackage rec {
+buildNpmPackage {
   pname = "sieve-editor-gui";
   version = "0.6.1-unstable-2024-01-06";
   nodejs = nodejs_20;
diff --git a/pkgs/by-name/si/sigrok-cli/package.nix b/pkgs/by-name/si/sigrok-cli/package.nix
index 666dfc1446d3..058f22e7e4fb 100644
--- a/pkgs/by-name/si/sigrok-cli/package.nix
+++ b/pkgs/by-name/si/sigrok-cli/package.nix
@@ -9,7 +9,7 @@
   libsigrokdecode,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sigrok-cli";
   version = "0.7.2-unstable-2023-04-10";
 
diff --git a/pkgs/by-name/si/sigrok-firmware-fx2lafw/package.nix b/pkgs/by-name/si/sigrok-firmware-fx2lafw/package.nix
index 5fcc883c4720..8662d32e07be 100644
--- a/pkgs/by-name/si/sigrok-firmware-fx2lafw/package.nix
+++ b/pkgs/by-name/si/sigrok-firmware-fx2lafw/package.nix
@@ -6,7 +6,7 @@
   sdcc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sigrok-firmware-fx2lafw";
   version = "0.1.7-unstable-2024-02-03";
 
diff --git a/pkgs/by-name/si/sigutils/package.nix b/pkgs/by-name/si/sigutils/package.nix
index a0ebb704137e..e5cf30fdfdd9 100644
--- a/pkgs/by-name/si/sigutils/package.nix
+++ b/pkgs/by-name/si/sigutils/package.nix
@@ -9,7 +9,7 @@
   volk,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sigutils";
   version = "unstable-2022-07-05";
 
diff --git a/pkgs/by-name/si/siji/package.nix b/pkgs/by-name/si/siji/package.nix
index 9fea0e378f9c..ea3cba7eef04 100644
--- a/pkgs/by-name/si/siji/package.nix
+++ b/pkgs/by-name/si/siji/package.nix
@@ -6,7 +6,7 @@
   xorg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "siji";
   version = "2016-05-13";
 
diff --git a/pkgs/by-name/si/silenthound/package.nix b/pkgs/by-name/si/silenthound/package.nix
index 1df9d25c8c37..35cc5ec32b56 100644
--- a/pkgs/by-name/si/silenthound/package.nix
+++ b/pkgs/by-name/si/silenthound/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "silenthound";
   version = "0-unstable-2022-12-14";
   format = "other";
diff --git a/pkgs/by-name/si/simplenes/package.nix b/pkgs/by-name/si/simplenes/package.nix
index 9745808d3521..3ed2efe18c23 100644
--- a/pkgs/by-name/si/simplenes/package.nix
+++ b/pkgs/by-name/si/simplenes/package.nix
@@ -6,7 +6,7 @@
   sfml,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "simplenes";
   version = "unstable-2019-03-13";
 
diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index 782dbd1ec0e6..8f5fa8f1e789 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -13,7 +13,7 @@
   giflib,
   pkg-config,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "skippy-xd";
   version = "0.8.0";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/sk/skydns/package.nix b/pkgs/by-name/sk/skydns/package.nix
index c247c27ffa8e..d765b14d40c2 100644
--- a/pkgs/by-name/sk/skydns/package.nix
+++ b/pkgs/by-name/sk/skydns/package.nix
@@ -6,7 +6,7 @@
   fetchpatch,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "skydns";
   version = "unstable-2019-10-15";
 
diff --git a/pkgs/by-name/sm/smpeg2/package.nix b/pkgs/by-name/sm/smpeg2/package.nix
index fa52e9aad9dd..983d28d30334 100644
--- a/pkgs/by-name/sm/smpeg2/package.nix
+++ b/pkgs/by-name/sm/smpeg2/package.nix
@@ -10,7 +10,7 @@
   SDL2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "smpeg2";
   version = "unstable-2022-05-26";
 
diff --git a/pkgs/by-name/sm/smuview/package.nix b/pkgs/by-name/sm/smuview/package.nix
index 05c3423f7110..a63444f53815 100644
--- a/pkgs/by-name/sm/smuview/package.nix
+++ b/pkgs/by-name/sm/smuview/package.nix
@@ -20,7 +20,7 @@
   qt5,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "smuview";
   version = "0.0.5-unstable-2023-04-12";
 
diff --git a/pkgs/by-name/sn/snowblind/package.nix b/pkgs/by-name/sn/snowblind/package.nix
index fdc34b0f0173..1e3056928232 100644
--- a/pkgs/by-name/sn/snowblind/package.nix
+++ b/pkgs/by-name/sn/snowblind/package.nix
@@ -5,7 +5,7 @@
   gtk-engine-murrine,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "snowblind";
   version = "2020-06-07";
 
diff --git a/pkgs/by-name/sp/spasm-ng/package.nix b/pkgs/by-name/sp/spasm-ng/package.nix
index db651ea8bb25..5716072d4585 100644
--- a/pkgs/by-name/sp/spasm-ng/package.nix
+++ b/pkgs/by-name/sp/spasm-ng/package.nix
@@ -9,7 +9,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "spasm-ng";
 
   version = "unstable-2022-07-05";
diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
index 9efbb3196eb4..4e3dd64755e0 100644
--- a/pkgs/by-name/sp/spectral-language-server/package.nix
+++ b/pkgs/by-name/sp/spectral-language-server/package.nix
@@ -62,7 +62,7 @@ let
     };
   });
 in
-buildNpmPackage rec {
+buildNpmPackage {
   pname = "spectral-language-server";
   version = "1.0.8-unstable-2023-06-06";
 
diff --git a/pkgs/by-name/sp/spike/package.nix b/pkgs/by-name/sp/spike/package.nix
index 8eb988bc9ce5..e6692b628eb8 100644
--- a/pkgs/by-name/sp/spike/package.nix
+++ b/pkgs/by-name/sp/spike/package.nix
@@ -6,7 +6,7 @@
   pkgsCross,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "spike";
   version = "1.1.0-unstable-2024-09-21";
 
diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index dd4bb0b76627..47b9544ee475 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -18,7 +18,7 @@ let
   # ROCm, if actively updated will always be at the latest version
   branch =
     if llvmMajor == "19" then
-      rec {
+      {
         version = "19.1.0";
         rev = "dad1f0eaab8047a4f73c50ed5f3d1694b78aae97";
         hash = "sha256-mUvDF5y+cBnqUaHjyiiE8cJGH5MfQMqGFy6bYv9vCVY=";
diff --git a/pkgs/by-name/sq/sqlboiler-crdb/package.nix b/pkgs/by-name/sq/sqlboiler-crdb/package.nix
index 8378d8d83177..c9f885bb37d6 100644
--- a/pkgs/by-name/sq/sqlboiler-crdb/package.nix
+++ b/pkgs/by-name/sq/sqlboiler-crdb/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "sqlboiler-crbd";
   version = "unstable-2022-06-12";
 
diff --git a/pkgs/by-name/sr/srt-to-vtt-cl/package.nix b/pkgs/by-name/sr/srt-to-vtt-cl/package.nix
index 970093ed822b..6a9f2feda465 100644
--- a/pkgs/by-name/sr/srt-to-vtt-cl/package.nix
+++ b/pkgs/by-name/sr/srt-to-vtt-cl/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "srt-to-vtt-cl";
   version = "unstable-2019-01-03";
 
diff --git a/pkgs/by-name/ss/ssl-proxy/package.nix b/pkgs/by-name/ss/ssl-proxy/package.nix
index dae973a6833c..302ad404127c 100644
--- a/pkgs/by-name/ss/ssl-proxy/package.nix
+++ b/pkgs/by-name/ss/ssl-proxy/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "ssl-proxy";
   version = "0.2.7-unstable-2024-02-05";
 
diff --git a/pkgs/by-name/ss/ssldump/package.nix b/pkgs/by-name/ss/ssldump/package.nix
index 7aafa270a432..c7927eb92acb 100644
--- a/pkgs/by-name/ss/ssldump/package.nix
+++ b/pkgs/by-name/ss/ssldump/package.nix
@@ -9,7 +9,7 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "ssldump";
   version = "1.8-unstable-2024-10-16";
 
diff --git a/pkgs/by-name/ss/sstp/package.nix b/pkgs/by-name/ss/sstp/package.nix
index 6d9727b1a157..5a76d5cf4046 100644
--- a/pkgs/by-name/ss/sstp/package.nix
+++ b/pkgs/by-name/ss/sstp/package.nix
@@ -9,7 +9,7 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sstp-client";
   version = "unstable-2023-03-25";
 
diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index 6745c432e1f8..c95600e836c4 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -17,7 +17,7 @@
   callPackage,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "stalwart-mail";
   version = "0.11.6-unstable-2025-02-04";
 
diff --git a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
index 7be812662cb4..4d218b8476dd 100644
--- a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
+++ b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "stardust-xr-atmosphere";
   version = "0-unstable-2024-08-22";
 
diff --git a/pkgs/by-name/st/stardust-xr-gravity/package.nix b/pkgs/by-name/st/stardust-xr-gravity/package.nix
index d467624bc0f2..075b066f0c35 100644
--- a/pkgs/by-name/st/stardust-xr-gravity/package.nix
+++ b/pkgs/by-name/st/stardust-xr-gravity/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "stardust-xr-gravity";
   version = "0-unstable-2024-12-29";
 
diff --git a/pkgs/by-name/st/stardust-xr-magnetar/package.nix b/pkgs/by-name/st/stardust-xr-magnetar/package.nix
index c56a17f12526..a6a8584e3675 100644
--- a/pkgs/by-name/st/stardust-xr-magnetar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-magnetar/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "stardust-xr-magnetar";
   version = "0-unstable-2024-12-29";
 
diff --git a/pkgs/by-name/st/stepreduce/package.nix b/pkgs/by-name/st/stepreduce/package.nix
index 4dc1eb389f86..36ac6c563a9a 100644
--- a/pkgs/by-name/st/stepreduce/package.nix
+++ b/pkgs/by-name/st/stepreduce/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "stepreduce";
   version = "unstable-2020-04-30";
 
diff --git a/pkgs/by-name/st/stfl/package.nix b/pkgs/by-name/st/stfl/package.nix
index 8a3079fbf679..44d6b12884a6 100644
--- a/pkgs/by-name/st/stfl/package.nix
+++ b/pkgs/by-name/st/stfl/package.nix
@@ -5,7 +5,7 @@
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "stfl";
   version = "0.24-unstable-2021-11-29";
 
diff --git a/pkgs/by-name/st/storrent/package.nix b/pkgs/by-name/st/storrent/package.nix
index 873885eb4417..6ddef0632e1e 100644
--- a/pkgs/by-name/st/storrent/package.nix
+++ b/pkgs/by-name/st/storrent/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "storrent";
   version = "unstable-2023-01-14";
 
diff --git a/pkgs/by-name/st/string-machine/package.nix b/pkgs/by-name/st/string-machine/package.nix
index 51c39f2a0c1d..bc18c722c825 100644
--- a/pkgs/by-name/st/string-machine/package.nix
+++ b/pkgs/by-name/st/string-machine/package.nix
@@ -10,7 +10,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "string-machine";
   version = "unstable-2020-01-20";
 
diff --git a/pkgs/by-name/st/stw/package.nix b/pkgs/by-name/st/stw/package.nix
index c842b28a0fcf..befe804242f1 100644
--- a/pkgs/by-name/st/stw/package.nix
+++ b/pkgs/by-name/st/stw/package.nix
@@ -8,7 +8,7 @@
   libXrender,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "stw";
   version = "unstable-2022-02-04";
 
diff --git a/pkgs/by-name/su/subtitleeditor/package.nix b/pkgs/by-name/su/subtitleeditor/package.nix
index 28b563fb9b46..eb4d1b777bb1 100644
--- a/pkgs/by-name/su/subtitleeditor/package.nix
+++ b/pkgs/by-name/su/subtitleeditor/package.nix
@@ -19,7 +19,7 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "subtitleeditor";
   version = "unstable-2019-11-30";
 
diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
index 4bf58e3ed202..eb92e3f342ce 100644
--- a/pkgs/by-name/su/sunxi-tools/package.nix
+++ b/pkgs/by-name/su/sunxi-tools/package.nix
@@ -8,7 +8,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sunxi-tools";
   version = "unstable-2021-08-29";
 
diff --git a/pkgs/by-name/sv/svgcleaner/package.nix b/pkgs/by-name/sv/svgcleaner/package.nix
index e54f59a5a10e..f7dc049c2f76 100644
--- a/pkgs/by-name/sv/svgcleaner/package.nix
+++ b/pkgs/by-name/sv/svgcleaner/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "SVGCleaner";
   version = "unstable-2021-08-30";
 
diff --git a/pkgs/by-name/sw/swaglyrics/package.nix b/pkgs/by-name/sw/swaglyrics/package.nix
index 55fd6459ae51..b2e567afc5cf 100644
--- a/pkgs/by-name/sw/swaglyrics/package.nix
+++ b/pkgs/by-name/sw/swaglyrics/package.nix
@@ -5,7 +5,7 @@
   ncurses,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "swaglyrics";
   version = "unstable-2021-06-17";
   format = "setuptools";
diff --git a/pkgs/by-name/sw/swapview/package.nix b/pkgs/by-name/sw/swapview/package.nix
index c4cc669c2b40..4ac7596d223a 100644
--- a/pkgs/by-name/sw/swapview/package.nix
+++ b/pkgs/by-name/sw/swapview/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "swapview";
   version = "0.1.0-unstable-2023-12-03";
 
diff --git a/pkgs/by-name/sw/swarm/package.nix b/pkgs/by-name/sw/swarm/package.nix
index 5ee833114a45..a3de9f7b983d 100644
--- a/pkgs/by-name/sw/swarm/package.nix
+++ b/pkgs/by-name/sw/swarm/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "swarm";
   version = "unstable-2019-03-11";
 
diff --git a/pkgs/by-name/sw/swaycons/package.nix b/pkgs/by-name/sw/swaycons/package.nix
index 54ea44a8fb47..0809525f63da 100644
--- a/pkgs/by-name/sw/swaycons/package.nix
+++ b/pkgs/by-name/sw/swaycons/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "swaycons";
   version = "unstable-2023-11-29";
 
diff --git a/pkgs/by-name/sw/swaywsr/package.nix b/pkgs/by-name/sw/swaywsr/package.nix
index 4bfec8b48fb3..3fddf12d35fc 100644
--- a/pkgs/by-name/sw/swaywsr/package.nix
+++ b/pkgs/by-name/sw/swaywsr/package.nix
@@ -6,7 +6,7 @@
   python3,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "swaywsr";
   version = "1.3.0";
 
diff --git a/pkgs/by-name/sw/swiftshader/package.nix b/pkgs/by-name/sw/swiftshader/package.nix
index 6bae629c6030..004e600725f1 100644
--- a/pkgs/by-name/sw/swiftshader/package.nix
+++ b/pkgs/by-name/sw/swiftshader/package.nix
@@ -7,7 +7,7 @@
   jq,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "swiftshader";
   version = "2023-09-11";
 
diff --git a/pkgs/by-name/sy/sycl-info/package.nix b/pkgs/by-name/sy/sycl-info/package.nix
index 9eb73919e1b4..2de3aa080de3 100644
--- a/pkgs/by-name/sy/sycl-info/package.nix
+++ b/pkgs/by-name/sy/sycl-info/package.nix
@@ -12,7 +12,7 @@
   doctest,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "sycl-info";
   version = "unstable-2019-11-19";
 
diff --git a/pkgs/by-name/sy/syntex/package.nix b/pkgs/by-name/sy/syntex/package.nix
index 196825716ba0..faf7257de051 100644
--- a/pkgs/by-name/sy/syntex/package.nix
+++ b/pkgs/by-name/sy/syntex/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   mono,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "syntex";
   version = "0.0pre20160915";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/sy/systemd-journal2gelf/package.nix b/pkgs/by-name/sy/systemd-journal2gelf/package.nix
index 2d9e8cf28278..c74c8f8699d9 100644
--- a/pkgs/by-name/sy/systemd-journal2gelf/package.nix
+++ b/pkgs/by-name/sy/systemd-journal2gelf/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "SystemdJournal2Gelf";
   version = "unstable-2023-03-10";
 
diff --git a/pkgs/by-name/ta/taizen/package.nix b/pkgs/by-name/ta/taizen/package.nix
index 640023c9cb37..ac4dbb58a009 100644
--- a/pkgs/by-name/ta/taizen/package.nix
+++ b/pkgs/by-name/ta/taizen/package.nix
@@ -10,7 +10,7 @@
   darwin,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "taizen";
   version = "unstable-2023-06-05";
 
diff --git a/pkgs/by-name/ta/taktuk/package.nix b/pkgs/by-name/ta/taktuk/package.nix
index bc4f95d1e4b3..32cd20582323 100644
--- a/pkgs/by-name/ta/taktuk/package.nix
+++ b/pkgs/by-name/ta/taktuk/package.nix
@@ -7,7 +7,7 @@
   buildPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "3.7.7";
   pname = "taktuk";
 
diff --git a/pkgs/by-name/ta/taskspooler/package.nix b/pkgs/by-name/ta/taskspooler/package.nix
index ae326ac01339..240cebbe1463 100644
--- a/pkgs/by-name/ta/taskspooler/package.nix
+++ b/pkgs/by-name/ta/taskspooler/package.nix
@@ -6,7 +6,7 @@
   coreutils,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "taskspooler";
   version = "1.0.1";
 
diff --git a/pkgs/by-name/tc/tcb/package.nix b/pkgs/by-name/tc/tcb/package.nix
index d020f55da3ee..efef365b159b 100644
--- a/pkgs/by-name/tc/tcb/package.nix
+++ b/pkgs/by-name/tc/tcb/package.nix
@@ -7,7 +7,7 @@
   libxcrypt,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tcb";
   version = "1.2";
 
diff --git a/pkgs/by-name/tc/tcount/package.nix b/pkgs/by-name/tc/tcount/package.nix
index 747e34c7a879..0a695c8f34f7 100644
--- a/pkgs/by-name/tc/tcount/package.nix
+++ b/pkgs/by-name/tc/tcount/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "tcount";
   version = "0-unstable-2023-04-20";
 
diff --git a/pkgs/by-name/td/tdfgo/package.nix b/pkgs/by-name/td/tdfgo/package.nix
index 07e0d2721c6c..f657b59dba11 100644
--- a/pkgs/by-name/td/tdfgo/package.nix
+++ b/pkgs/by-name/td/tdfgo/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "tdfgo";
   version = "unstable-2022-08-25";
 
diff --git a/pkgs/by-name/td/tdns-cli/package.nix b/pkgs/by-name/td/tdns-cli/package.nix
index 864491081e28..b3e32aba17b5 100644
--- a/pkgs/by-name/td/tdns-cli/package.nix
+++ b/pkgs/by-name/td/tdns-cli/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "tdns-cli";
   version = "unstable-2021-02-19";
 
diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
index 19a6147daeb9..c059bc8c602e 100644
--- a/pkgs/by-name/te/tenere/package.nix
+++ b/pkgs/by-name/te/tenere/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "tenere";
   version = "0.11.2-unstable-2024-12-05";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/te/termsonic/package.nix b/pkgs/by-name/te/termsonic/package.nix
index e21e66ab9b24..c3374e668119 100644
--- a/pkgs/by-name/te/termsonic/package.nix
+++ b/pkgs/by-name/te/termsonic/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   alsa-lib,
 }:
-buildGoModule rec {
+buildGoModule {
   name = "termsonic";
   version = "0-unstable-2025-01-07";
 
diff --git a/pkgs/by-name/te/tes3cmd/package.nix b/pkgs/by-name/te/tes3cmd/package.nix
index 194a89dd694b..46799c7175e2 100644
--- a/pkgs/by-name/te/tes3cmd/package.nix
+++ b/pkgs/by-name/te/tes3cmd/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tes3cmd";
   version = "0.40-pre-release-2";
 
diff --git a/pkgs/by-name/te/tewisay/package.nix b/pkgs/by-name/te/tewisay/package.nix
index cf08d8f9c2b8..0a5a57534db7 100644
--- a/pkgs/by-name/te/tewisay/package.nix
+++ b/pkgs/by-name/te/tewisay/package.nix
@@ -5,7 +5,7 @@
   unstableGitUpdater,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "tewisay";
   version = "0-unstable-2022-11-04";
 
diff --git a/pkgs/by-name/tf/tftp-hpa/package.nix b/pkgs/by-name/tf/tftp-hpa/package.nix
index 8a41255c8398..55b1dd5f7c5a 100644
--- a/pkgs/by-name/tf/tftp-hpa/package.nix
+++ b/pkgs/by-name/tf/tftp-hpa/package.nix
@@ -6,7 +6,7 @@
   automake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tftp-hpa";
   version = "5.2-untagged-2024-06-10";
   src = fetchgit {
diff --git a/pkgs/by-name/ti/timezonemap/package.nix b/pkgs/by-name/ti/timezonemap/package.nix
index e886d8646cbb..ee22fb26d8fb 100644
--- a/pkgs/by-name/ti/timezonemap/package.nix
+++ b/pkgs/by-name/ti/timezonemap/package.nix
@@ -13,7 +13,7 @@
   libsoup_2_4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "timezonemap";
   version = "0.4.5.1";
 
diff --git a/pkgs/by-name/ti/tinyalsa/package.nix b/pkgs/by-name/ti/tinyalsa/package.nix
index e21bf9f0b884..1eb5c3052268 100644
--- a/pkgs/by-name/ti/tinyalsa/package.nix
+++ b/pkgs/by-name/ti/tinyalsa/package.nix
@@ -5,7 +5,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tinyalsa";
   version = "unstable-2022-06-05";
 
diff --git a/pkgs/by-name/tm/tmpi/package.nix b/pkgs/by-name/tm/tmpi/package.nix
index ce2430a4ed9b..49d9f6160bb3 100644
--- a/pkgs/by-name/tm/tmpi/package.nix
+++ b/pkgs/by-name/tm/tmpi/package.nix
@@ -9,7 +9,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tmpi";
   version = "0-unstable-2022-02-22";
 
diff --git a/pkgs/by-name/to/tomlc99/package.nix b/pkgs/by-name/to/tomlc99/package.nix
index 4acc766352ca..876753f7ac50 100644
--- a/pkgs/by-name/to/tomlc99/package.nix
+++ b/pkgs/by-name/to/tomlc99/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tomlc99";
   version = "0.pre+date=2022-04-04";
 
diff --git a/pkgs/by-name/to/tomlcpp/package.nix b/pkgs/by-name/to/tomlcpp/package.nix
index cfb6e845e873..6667ffefc250 100644
--- a/pkgs/by-name/to/tomlcpp/package.nix
+++ b/pkgs/by-name/to/tomlcpp/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tomlcpp";
   version = "0.pre+date=2022-06-25";
 
diff --git a/pkgs/by-name/tr/tr-patcher/package.nix b/pkgs/by-name/tr/tr-patcher/package.nix
index af6405f2ac08..0ce33e50ecf7 100644
--- a/pkgs/by-name/tr/tr-patcher/package.nix
+++ b/pkgs/by-name/tr/tr-patcher/package.nix
@@ -13,7 +13,7 @@ let
     sha256 = "136zd2s73b4n1w2n34wxi656bm448748nn3y7a64fd89ysg9n7n8";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tr-patcher";
   version = "1.0.5";
 
diff --git a/pkgs/by-name/tr/transmission-rss/package.nix b/pkgs/by-name/tr/transmission-rss/package.nix
index e7f430edb1dd..1fceafe35b86 100644
--- a/pkgs/by-name/tr/transmission-rss/package.nix
+++ b/pkgs/by-name/tr/transmission-rss/package.nix
@@ -8,7 +8,7 @@
   darwin,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   version = "0.3.1";
   pname = "transmission-rss";
 
diff --git a/pkgs/by-name/tr/trellis/package.nix b/pkgs/by-name/tr/trellis/package.nix
index f69007967b2d..bafd30b83657 100644
--- a/pkgs/by-name/tr/trellis/package.nix
+++ b/pkgs/by-name/tr/trellis/package.nix
@@ -29,7 +29,7 @@ let
   };
 
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "trellis";
   version = "unstable-2022-09-14";
 
diff --git a/pkgs/by-name/tr/triehash/package.nix b/pkgs/by-name/tr/triehash/package.nix
index 007a8040a707..8e7b435336db 100644
--- a/pkgs/by-name/tr/triehash/package.nix
+++ b/pkgs/by-name/tr/triehash/package.nix
@@ -5,7 +5,7 @@
   perlPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "triehash";
   version = "0.3";
 
diff --git a/pkgs/by-name/tt/tt-rss-plugin-auth-ldap/package.nix b/pkgs/by-name/tt/tt-rss-plugin-auth-ldap/package.nix
index 5fc11d572ce3..c3d7f206e5b3 100644
--- a/pkgs/by-name/tt/tt-rss-plugin-auth-ldap/package.nix
+++ b/pkgs/by-name/tt/tt-rss-plugin-auth-ldap/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tt-rss-plugin-auth-ldap";
   version = "unstable-2022-11-30";
 
diff --git a/pkgs/by-name/tt/tty-clock/package.nix b/pkgs/by-name/tt/tty-clock/package.nix
index 702e9264cd7f..b284a7137cb9 100644
--- a/pkgs/by-name/tt/tty-clock/package.nix
+++ b/pkgs/by-name/tt/tty-clock/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tty-clock";
   version = "2.3+unstable=2021-04-07";
 
diff --git a/pkgs/by-name/tv/tvnamer/package.nix b/pkgs/by-name/tv/tvnamer/package.nix
index 72ef463bd954..bfaafa788a3d 100644
--- a/pkgs/by-name/tv/tvnamer/package.nix
+++ b/pkgs/by-name/tv/tvnamer/package.nix
@@ -7,7 +7,7 @@
 let
   python' = python3.override {
     self = python';
-    packageOverrides = final: prev: rec {
+    packageOverrides = final: prev: {
       # tvdb_api v3.1.0 has a hard requirement on requests-cache < 0.6
       requests-cache = prev.requests-cache.overridePythonAttrs (oldAttrs: rec {
         version = "0.5.2";
diff --git a/pkgs/by-name/tw/twilight-kde/package.nix b/pkgs/by-name/tw/twilight-kde/package.nix
index 5f0330d16fbf..89df694959ef 100644
--- a/pkgs/by-name/tw/twilight-kde/package.nix
+++ b/pkgs/by-name/tw/twilight-kde/package.nix
@@ -5,7 +5,7 @@
   unstableGitUpdater,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "twilight-kde";
   version = "0-unstable-2023-03-09";
 
diff --git a/pkgs/by-name/u0/u001-font/package.nix b/pkgs/by-name/u0/u001-font/package.nix
index 0033dc544243..5680cf6aff7a 100644
--- a/pkgs/by-name/u0/u001-font/package.nix
+++ b/pkgs/by-name/u0/u001-font/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "u001";
   version = "unstable-2016-08-01"; # date in the zip file, actual creation date unknown
 
diff --git a/pkgs/by-name/ua/ua/package.nix b/pkgs/by-name/ua/ua/package.nix
index 441c2e8fc2f4..33b639fdaf75 100644
--- a/pkgs/by-name/ua/ua/package.nix
+++ b/pkgs/by-name/ua/ua/package.nix
@@ -7,7 +7,7 @@
   libxml2,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "ua";
   version = "unstable-2022-10-23";
 
diff --git a/pkgs/by-name/ud/udis86/package.nix b/pkgs/by-name/ud/udis86/package.nix
index e0121bbbd847..5c3dbf862887 100644
--- a/pkgs/by-name/ud/udis86/package.nix
+++ b/pkgs/by-name/ud/udis86/package.nix
@@ -7,7 +7,7 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "udis86";
   version = "unstable-2014-12-25";
 
diff --git a/pkgs/by-name/ud/udunits/package.nix b/pkgs/by-name/ud/udunits/package.nix
index c541797022a4..ae4c542ae0f9 100644
--- a/pkgs/by-name/ud/udunits/package.nix
+++ b/pkgs/by-name/ud/udunits/package.nix
@@ -10,7 +10,7 @@
   texinfo,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "udunits";
   version = "unstable-2021-03-17";
 
diff --git a/pkgs/by-name/uh/uhexen2/package.nix b/pkgs/by-name/uh/uhexen2/package.nix
index 4ac7dd2236ae..1c56aaacf586 100644
--- a/pkgs/by-name/uh/uhexen2/package.nix
+++ b/pkgs/by-name/uh/uhexen2/package.nix
@@ -9,7 +9,7 @@
   xdelta,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "uhexen2";
   version = "1.5.9";
 
diff --git a/pkgs/by-name/uh/uhub/package.nix b/pkgs/by-name/uh/uhub/package.nix
index 44053edfc6d0..5880c7bd0651 100644
--- a/pkgs/by-name/uh/uhub/package.nix
+++ b/pkgs/by-name/uh/uhub/package.nix
@@ -12,7 +12,7 @@
 
 assert tlsSupport -> openssl != null;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "uhub";
   version = "unstable-2019-12-13";
 
diff --git a/pkgs/by-name/ui/uif2iso/package.nix b/pkgs/by-name/ui/uif2iso/package.nix
index fb236b36b3b3..b20265bbf896 100644
--- a/pkgs/by-name/ui/uif2iso/package.nix
+++ b/pkgs/by-name/ui/uif2iso/package.nix
@@ -6,7 +6,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "uif2iso";
   version = "0.1.7";
 
diff --git a/pkgs/by-name/un/unconvert/package.nix b/pkgs/by-name/un/unconvert/package.nix
index aab3ac49168f..18414630ade3 100644
--- a/pkgs/by-name/un/unconvert/package.nix
+++ b/pkgs/by-name/un/unconvert/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "unconvert";
   version = "0-unstable-2023-09-07";
 
diff --git a/pkgs/by-name/un/undefined-medium/package.nix b/pkgs/by-name/un/undefined-medium/package.nix
index 93a358db67fb..452a0d612fce 100644
--- a/pkgs/by-name/un/undefined-medium/package.nix
+++ b/pkgs/by-name/un/undefined-medium/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "undefined-medium";
   version = "1.3";
 
diff --git a/pkgs/by-name/un/undistract-me/package.nix b/pkgs/by-name/un/undistract-me/package.nix
index 32f010b1b55e..e0b6dab5c695 100644
--- a/pkgs/by-name/un/undistract-me/package.nix
+++ b/pkgs/by-name/un/undistract-me/package.nix
@@ -11,7 +11,7 @@
   xprop,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "undistract-me";
   version = "unstable-2020-08-09";
 
diff --git a/pkgs/by-name/un/uni-sync/package.nix b/pkgs/by-name/un/uni-sync/package.nix
index 11f9d379aed4..cfeccfa91c01 100644
--- a/pkgs/by-name/un/uni-sync/package.nix
+++ b/pkgs/by-name/un/uni-sync/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libudev-zero,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "uni-sync";
   version = "0.2.0";
 
diff --git a/pkgs/by-name/un/unzrip/package.nix b/pkgs/by-name/un/unzrip/package.nix
index bbc12ffb6e23..592a9d6650ed 100644
--- a/pkgs/by-name/un/unzrip/package.nix
+++ b/pkgs/by-name/un/unzrip/package.nix
@@ -6,7 +6,7 @@
   zstd,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "unzrip";
   version = "unstable-2023-04-16";
 
diff --git a/pkgs/by-name/up/upspin/package.nix b/pkgs/by-name/up/upspin/package.nix
index 4148d30da9f1..5824ea403b54 100644
--- a/pkgs/by-name/up/upspin/package.nix
+++ b/pkgs/by-name/up/upspin/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "upspin";
   version = "unstable-2023-02-05";
 
diff --git a/pkgs/by-name/us/usb-reset/package.nix b/pkgs/by-name/us/usb-reset/package.nix
index 05ebebb286ef..8f722dd3c652 100644
--- a/pkgs/by-name/us/usb-reset/package.nix
+++ b/pkgs/by-name/us/usb-reset/package.nix
@@ -5,7 +5,7 @@
   libusb1,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "usb-reset";
   # not tagged, but changelog has this with the date of the e9a9d6c commit
   # and no significant change occured between bumping the version in the Makefile and that
diff --git a/pkgs/by-name/us/username-anarchy/package.nix b/pkgs/by-name/us/username-anarchy/package.nix
index ed2271e0df69..79f0a455ad21 100644
--- a/pkgs/by-name/us/username-anarchy/package.nix
+++ b/pkgs/by-name/us/username-anarchy/package.nix
@@ -5,7 +5,7 @@
   ruby,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "username-anarchy";
   version = "0.5";
 
diff --git a/pkgs/by-name/us/usync/package.nix b/pkgs/by-name/us/usync/package.nix
index 872aa26187b7..570d9d20d731 100644
--- a/pkgs/by-name/us/usync/package.nix
+++ b/pkgs/by-name/us/usync/package.nix
@@ -7,7 +7,7 @@
   unison,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "usync";
   version = "0.0.3";
 
diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
index 7a60db4fd765..7622c9b08122 100644
--- a/pkgs/by-name/ut/utpm/package.nix
+++ b/pkgs/by-name/ut/utpm/package.nix
@@ -5,7 +5,7 @@
   openssl,
   pkg-config,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "utpm";
   version = "0-unstable-2024-12-17";
 
diff --git a/pkgs/by-name/ut/utterly-round-plasma-style/package.nix b/pkgs/by-name/ut/utterly-round-plasma-style/package.nix
index 9c943f6d35ba..ccb50b1359a3 100644
--- a/pkgs/by-name/ut/utterly-round-plasma-style/package.nix
+++ b/pkgs/by-name/ut/utterly-round-plasma-style/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "utterly-round-plasma-style";
   version = "2.1";
 
diff --git a/pkgs/by-name/va/vala-lint/package.nix b/pkgs/by-name/va/vala-lint/package.nix
index 8a2d5d2220d8..f4ff005875ba 100644
--- a/pkgs/by-name/va/vala-lint/package.nix
+++ b/pkgs/by-name/va/vala-lint/package.nix
@@ -14,7 +14,7 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vala-lint";
   version = "0-unstable-2024-08-28";
 
diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
index c821f1531723..846ea62fa65c 100644
--- a/pkgs/by-name/va/vanguards/package.nix
+++ b/pkgs/by-name/va/vanguards/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   lib,
 }:
-python312Packages.buildPythonApplication rec {
+python312Packages.buildPythonApplication {
   pname = "vanguards";
   version = "0.3.1-unstable-2023-10-31";
 
diff --git a/pkgs/by-name/vb/vboot_reference/package.nix b/pkgs/by-name/vb/vboot_reference/package.nix
index 3489f6c20ef7..f6aee1214a92 100644
--- a/pkgs/by-name/vb/vboot_reference/package.nix
+++ b/pkgs/by-name/vb/vboot_reference/package.nix
@@ -9,7 +9,7 @@
   xz,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "111.15329";
 
   pname = "vboot_reference";
diff --git a/pkgs/by-name/vc/vcprompt/package.nix b/pkgs/by-name/vc/vcprompt/package.nix
index e2dc6dff770b..693ac5c9d628 100644
--- a/pkgs/by-name/vc/vcprompt/package.nix
+++ b/pkgs/by-name/vc/vcprompt/package.nix
@@ -6,7 +6,7 @@
   sqlite,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vcprompt";
   version = "1.3.0-unstable-2020-12-28";
 
diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index 35eca535a59f..da20022db086 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -88,7 +88,7 @@ let
     rev = "5ed79544161e0fa9a55faa7c0a5f299e828e12ab"; # tip of branch v2
     sha256 = "0c6qpigyr0ppvra20hcy1fdcmqa212jckb9wkx4f6fgdby7565wv";
   };
-  vcv-rtaudio = stdenv.mkDerivation rec {
+  vcv-rtaudio = stdenv.mkDerivation {
     pname = "vcv-rtaudio";
     version = "unstable-2020-01-30";
 
diff --git a/pkgs/by-name/vg/vgmtools/package.nix b/pkgs/by-name/vg/vgmtools/package.nix
index 114706dd074b..aa2f4c961389 100644
--- a/pkgs/by-name/vg/vgmtools/package.nix
+++ b/pkgs/by-name/vg/vgmtools/package.nix
@@ -7,7 +7,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vgmtools";
   version = "0.1-unstable-2023-08-27";
 
diff --git a/pkgs/by-name/vh/vhd2vl/package.nix b/pkgs/by-name/vh/vhd2vl/package.nix
index 9188407708ff..c5cf0a60ffa3 100644
--- a/pkgs/by-name/vh/vhd2vl/package.nix
+++ b/pkgs/by-name/vh/vhd2vl/package.nix
@@ -8,7 +8,7 @@
   which,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vhd2vl";
   version = "unstable-2022-12-26";
 
diff --git a/pkgs/by-name/vi/viewnior/package.nix b/pkgs/by-name/vi/viewnior/package.nix
index b973bb1be339..c27a79bd70a9 100644
--- a/pkgs/by-name/vi/viewnior/package.nix
+++ b/pkgs/by-name/vi/viewnior/package.nix
@@ -22,7 +22,7 @@
   librsvg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "viewnior-gtk3";
   version = "1.8-unstable-2023-11-23";
 
diff --git a/pkgs/by-name/vi/viw/package.nix b/pkgs/by-name/vi/viw/package.nix
index 48fda77df6d4..60528f8e1b59 100644
--- a/pkgs/by-name/vi/viw/package.nix
+++ b/pkgs/by-name/vi/viw/package.nix
@@ -5,7 +5,7 @@
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "viw";
   version = "unstable-20171029";
 
diff --git a/pkgs/by-name/vk/vkmark/package.nix b/pkgs/by-name/vk/vkmark/package.nix
index fde8e189455d..5bc45e153067 100644
--- a/pkgs/by-name/vk/vkmark/package.nix
+++ b/pkgs/by-name/vk/vkmark/package.nix
@@ -17,7 +17,7 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vkmark";
   version = "2017.08-unstable-2023-04-12";
 
diff --git a/pkgs/by-name/vm/vmime/package.nix b/pkgs/by-name/vm/vmime/package.nix
index b67aed419d5c..7b82f03b1cfe 100644
--- a/pkgs/by-name/vm/vmime/package.nix
+++ b/pkgs/by-name/vm/vmime/package.nix
@@ -14,7 +14,7 @@
   sendmailPath ? "/run/wrappers/bin/sendmail",
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vmime";
   # XXX: using unstable rev for now to comply with the removal of
   # deprecated symbols in the latest release of gsasl
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 947c04a39899..525610b637c5 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -45,7 +45,7 @@ let
     sha256 = "sha256-JSEW1gqQuLGRkathlwZU/TnG6dL/xWKW4//SfE+kO0A=";
   };
 
-  vmware-unpack-env = buildFHSEnv rec {
+  vmware-unpack-env = buildFHSEnv {
     pname = "vmware-unpack-env";
     inherit version;
     targetPkgs = pkgs: [ zlib ];
diff --git a/pkgs/by-name/vo/vobsub2srt/package.nix b/pkgs/by-name/vo/vobsub2srt/package.nix
index 3fdd398bd5fe..71ec2ceb2d68 100644
--- a/pkgs/by-name/vo/vobsub2srt/package.nix
+++ b/pkgs/by-name/vo/vobsub2srt/package.nix
@@ -8,7 +8,7 @@
   tesseract3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vobsub2srt";
   version = "unstable-2014-08-17";
 
diff --git a/pkgs/by-name/vo/voidmap/package.nix b/pkgs/by-name/vo/voidmap/package.nix
index 625035b74ad1..04760434fea3 100644
--- a/pkgs/by-name/vo/voidmap/package.nix
+++ b/pkgs/by-name/vo/voidmap/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "voidmap";
   version = "1.1.5-unstable-2023-09-13";
 
diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
index b6433766642d..b0bef0f92861 100644
--- a/pkgs/by-name/vo/volanta/package.nix
+++ b/pkgs/by-name/vo/volanta/package.nix
@@ -13,7 +13,7 @@ let
   };
   appImageContents = appimageTools.extract { inherit pname version src; };
 in
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 {
   inherit pname version src;
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/vu/vul/package.nix b/pkgs/by-name/vu/vul/package.nix
index 180054d88346..7f00530033dd 100644
--- a/pkgs/by-name/vu/vul/package.nix
+++ b/pkgs/by-name/vu/vul/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vul";
   version = "unstable-2022-07-02";
 
diff --git a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
index 342b81c2314a..5a83a31e6d52 100644
--- a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
+++ b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
@@ -14,7 +14,7 @@
   wayland,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "vulkan-hdr-layer-kwin6";
   version = "0-unstable-2025-02-13";
 
diff --git a/pkgs/by-name/vu/vulkan-helper/package.nix b/pkgs/by-name/vu/vulkan-helper/package.nix
index 5f653ef99d3a..c064004ed831 100644
--- a/pkgs/by-name/vu/vulkan-helper/package.nix
+++ b/pkgs/by-name/vu/vulkan-helper/package.nix
@@ -6,7 +6,7 @@
   addDriverRunpath,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "vulkan-helper";
   version = "unstable-2023-12-22";
 
diff --git a/pkgs/by-name/vu/vulnix/package.nix b/pkgs/by-name/vu/vulnix/package.nix
index 89b361bbff78..ff03799f0694 100644
--- a/pkgs/by-name/vu/vulnix/package.nix
+++ b/pkgs/by-name/vu/vulnix/package.nix
@@ -6,7 +6,7 @@
   ronn,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "vulnix";
   version = "1.10.2";
 
diff --git a/pkgs/by-name/wa/watchmate/package.nix b/pkgs/by-name/wa/watchmate/package.nix
index f7be89bed47e..97965a83a1a9 100644
--- a/pkgs/by-name/wa/watchmate/package.nix
+++ b/pkgs/by-name/wa/watchmate/package.nix
@@ -14,7 +14,7 @@
 let
   releaseVersion = "0.5.2";
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "watchmate";
   version = "${releaseVersion}-unstable-2024-08-13";
 
diff --git a/pkgs/by-name/wa/wavefunctioncollapse/package.nix b/pkgs/by-name/wa/wavefunctioncollapse/package.nix
index 82e289116149..6d9b6ce6aa8a 100644
--- a/pkgs/by-name/wa/wavefunctioncollapse/package.nix
+++ b/pkgs/by-name/wa/wavefunctioncollapse/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   mono,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wavefunctioncollapse";
   version = "0.0pre20170130";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
index 03e589c03cf1..dfa348e489c5 100644
--- a/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
+++ b/pkgs/by-name/wa/wayland-proxy-virtwl/package.nix
@@ -7,7 +7,7 @@
   unstableGitUpdater,
 }:
 
-ocamlPackages.buildDunePackage rec {
+ocamlPackages.buildDunePackage {
   pname = "wayland-proxy-virtwl";
   version = "0-unstable-2025-01-07";
 
diff --git a/pkgs/by-name/wa/wayv/package.nix b/pkgs/by-name/wa/wayv/package.nix
index f44721b4a8fd..9fd3516d8f88 100644
--- a/pkgs/by-name/wa/wayv/package.nix
+++ b/pkgs/by-name/wa/wayv/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   libX11,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wayv";
   version = "0.3";
 
diff --git a/pkgs/by-name/we/webdav-server-rs/package.nix b/pkgs/by-name/we/webdav-server-rs/package.nix
index 7e3530dde3dc..2d79878761f9 100644
--- a/pkgs/by-name/we/webdav-server-rs/package.nix
+++ b/pkgs/by-name/we/webdav-server-rs/package.nix
@@ -9,7 +9,7 @@
   enablePAM ? stdenv.hostPlatform.isLinux,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "webdav-server-rs";
   # The v0.4.0 tag cannot build.  So we use the 547602e commit.
   version = "unstable-2021-08-16";
diff --git a/pkgs/by-name/we/wemux/package.nix b/pkgs/by-name/we/wemux/package.nix
index af160816c27f..ff9c47694a4e 100644
--- a/pkgs/by-name/we/wemux/package.nix
+++ b/pkgs/by-name/we/wemux/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wemux";
   version = "unstable-2021-04-16";
 
diff --git a/pkgs/by-name/we/wev/package.nix b/pkgs/by-name/we/wev/package.nix
index 50cda930833a..6a71fa877c51 100644
--- a/pkgs/by-name/we/wev/package.nix
+++ b/pkgs/by-name/we/wev/package.nix
@@ -10,7 +10,7 @@
   libxkbcommon,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wev";
   version = "1.0.0-unstable-2022-09-14";
 
diff --git a/pkgs/by-name/wg/wgautomesh/package.nix b/pkgs/by-name/wg/wgautomesh/package.nix
index a017c7790a28..3f7180bdf789 100644
--- a/pkgs/by-name/wg/wgautomesh/package.nix
+++ b/pkgs/by-name/wg/wgautomesh/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitea,
   rustPlatform,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "wgautomesh";
   version = "unstable-20240524";
 
diff --git a/pkgs/by-name/wh/whereami/package.nix b/pkgs/by-name/wh/whereami/package.nix
index 42acd443342a..8bf873e16a35 100644
--- a/pkgs/by-name/wh/whereami/package.nix
+++ b/pkgs/by-name/wh/whereami/package.nix
@@ -7,7 +7,7 @@
 let
   libExt = stdenv.hostPlatform.extensions.sharedLibrary;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "whereami";
   version = "unstable-2022-02-18";
 
diff --git a/pkgs/by-name/wi/with-shell/package.nix b/pkgs/by-name/wi/with-shell/package.nix
index 31d40475b2f3..2b4069da2786 100644
--- a/pkgs/by-name/wi/with-shell/package.nix
+++ b/pkgs/by-name/wi/with-shell/package.nix
@@ -5,7 +5,7 @@
   installShellFiles,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "with";
   version = "unstable-2018-03-20";
 
diff --git a/pkgs/by-name/wi/witnessme/package.nix b/pkgs/by-name/wi/witnessme/package.nix
index 4f2ca939af4c..9f09afe60b4b 100644
--- a/pkgs/by-name/wi/witnessme/package.nix
+++ b/pkgs/by-name/wi/witnessme/package.nix
@@ -5,7 +5,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication {
   pname = "witnessme";
   version = "0-unstable-2023-12-06";
   pyproject = true;
diff --git a/pkgs/by-name/wl/wl-gammactl/package.nix b/pkgs/by-name/wl/wl-gammactl/package.nix
index 203d1da189da..a9e0e639f84e 100644
--- a/pkgs/by-name/wl/wl-gammactl/package.nix
+++ b/pkgs/by-name/wl/wl-gammactl/package.nix
@@ -12,7 +12,7 @@
   glib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wl-gammactl";
   version = "unstable-2021-09-13";
 
diff --git a/pkgs/by-name/wl/wlinhibit/package.nix b/pkgs/by-name/wl/wlinhibit/package.nix
index 1d787f787193..4117d51dde8f 100644
--- a/pkgs/by-name/wl/wlinhibit/package.nix
+++ b/pkgs/by-name/wl/wlinhibit/package.nix
@@ -9,7 +9,7 @@
   wayland-protocols,
   wayland-scanner,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wlinhibit";
   version = "0.1.1";
 
diff --git a/pkgs/by-name/wl/wlock/package.nix b/pkgs/by-name/wl/wlock/package.nix
index bb0712485abf..beee1d75a1d6 100644
--- a/pkgs/by-name/wl/wlock/package.nix
+++ b/pkgs/by-name/wl/wlock/package.nix
@@ -9,7 +9,7 @@
   libxkbcommon,
   wayland-scanner,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wlock";
   version = "0-unstable-2024-09-13";
 
diff --git a/pkgs/by-name/wl/wlprop/package.nix b/pkgs/by-name/wl/wlprop/package.nix
index b6c0dd2d613a..2317cc541e57 100644
--- a/pkgs/by-name/wl/wlprop/package.nix
+++ b/pkgs/by-name/wl/wlprop/package.nix
@@ -10,7 +10,7 @@
   bash,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wlprop";
   version = "unstable-2022-08-18";
 
diff --git a/pkgs/by-name/wm/wmenu/package.nix b/pkgs/by-name/wm/wmenu/package.nix
index e5704bc65656..6dab92eaa079 100644
--- a/pkgs/by-name/wm/wmenu/package.nix
+++ b/pkgs/by-name/wm/wmenu/package.nix
@@ -14,7 +14,7 @@
   scdoc,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wmenu";
   version = "0.1.9-unstable-2025-03-01";
 
diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index 4cdb8371e12b..ad9105498f73 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -16,7 +16,7 @@
   which,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wmii";
   version = "0-unstable-2023-09-30";
 
diff --git a/pkgs/by-name/wo/wooting-udev-rules/package.nix b/pkgs/by-name/wo/wooting-udev-rules/package.nix
index 0bdd12f32028..837668aa3edb 100644
--- a/pkgs/by-name/wo/wooting-udev-rules/package.nix
+++ b/pkgs/by-name/wo/wooting-udev-rules/package.nix
@@ -1,6 +1,6 @@
 { lib, stdenv }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wooting-udev-rules";
   version = "0-unstable-2024-11-20";
 
diff --git a/pkgs/by-name/ws/wshowkeys/package.nix b/pkgs/by-name/ws/wshowkeys/package.nix
index 72777ca9e575..a653674c9572 100644
--- a/pkgs/by-name/ws/wshowkeys/package.nix
+++ b/pkgs/by-name/ws/wshowkeys/package.nix
@@ -14,7 +14,7 @@
   libxkbcommon,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wshowkeys-unstable";
   version = "2021-08-01";
 
diff --git a/pkgs/by-name/ww/wwcd/package.nix b/pkgs/by-name/ww/wwcd/package.nix
index 344b89f80b79..6e982cd87643 100644
--- a/pkgs/by-name/ww/wwcd/package.nix
+++ b/pkgs/by-name/ww/wwcd/package.nix
@@ -7,7 +7,7 @@
   check,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "wwcd";
   version = "unstable-2022-02-05";
 
diff --git a/pkgs/by-name/x1/x11spice/package.nix b/pkgs/by-name/x1/x11spice/package.nix
index d4d4fb272cc4..8197f50623e0 100644
--- a/pkgs/by-name/x1/x11spice/package.nix
+++ b/pkgs/by-name/x1/x11spice/package.nix
@@ -10,7 +10,7 @@
   spice-protocol,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "x11spice";
   version = "2019-08-20";
 
diff --git a/pkgs/by-name/x2/x264/package.nix b/pkgs/by-name/x2/x264/package.nix
index e7048cbb8c33..48852d9215b0 100644
--- a/pkgs/by-name/x2/x264/package.nix
+++ b/pkgs/by-name/x2/x264/package.nix
@@ -6,7 +6,7 @@
   enableShared ? !stdenv.hostPlatform.isStatic,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "x264";
   version = "0-unstable-2025-01-03";
 
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index f253d3649382..d3570b2e8ea4 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -36,7 +36,7 @@ let
     sha256 = "Z3aqo1T1pE40nws8F21JiMiKYYwu30bJijeuicBp3NA=";
   };
 
-  x2go-perl = perlPackages.buildPerlPackage rec {
+  x2go-perl = perlPackages.buildPerlPackage {
     pname = "X2Go";
     inherit version src;
     makeFlags = [
diff --git a/pkgs/by-name/x2/x2x/package.nix b/pkgs/by-name/x2/x2x/package.nix
index 52999df665e4..78475b52c52b 100644
--- a/pkgs/by-name/x2/x2x/package.nix
+++ b/pkgs/by-name/x2/x2x/package.nix
@@ -10,7 +10,7 @@
   libXi,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "x2x";
   version = "unstable-2023-04-30";
 
diff --git a/pkgs/by-name/x8/x86info/package.nix b/pkgs/by-name/x8/x86info/package.nix
index c31d3d0da2f0..e41feea273b3 100644
--- a/pkgs/by-name/x8/x86info/package.nix
+++ b/pkgs/by-name/x8/x86info/package.nix
@@ -7,7 +7,7 @@
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "x86info";
   version = "unstable-2021-08-07";
 
diff --git a/pkgs/by-name/xa/xalanc/package.nix b/pkgs/by-name/xa/xalanc/package.nix
index aaaa07793054..d8e898ab47da 100644
--- a/pkgs/by-name/xa/xalanc/package.nix
+++ b/pkgs/by-name/xa/xalanc/package.nix
@@ -7,7 +7,7 @@
   cmake,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xalan-c";
   version = "1.12.0";
 
diff --git a/pkgs/by-name/xc/xcape/package.nix b/pkgs/by-name/xc/xcape/package.nix
index cecd684087b4..43f6ae554fb7 100644
--- a/pkgs/by-name/xc/xcape/package.nix
+++ b/pkgs/by-name/xc/xcape/package.nix
@@ -9,7 +9,7 @@
   libXi,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xcape";
   version = "unstable-2018-03-01";
 
diff --git a/pkgs/by-name/xc/xcircuit/package.nix b/pkgs/by-name/xc/xcircuit/package.nix
index 9aab3b301def..7fb29d3f0f6a 100644
--- a/pkgs/by-name/xc/xcircuit/package.nix
+++ b/pkgs/by-name/xc/xcircuit/package.nix
@@ -14,7 +14,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   version = "3.10.37";
   pname = "xcircuit";
 
diff --git a/pkgs/by-name/xe/xen-guest-agent/package.nix b/pkgs/by-name/xe/xen-guest-agent/package.nix
index f0f899d34513..0f598ac2ed0d 100644
--- a/pkgs/by-name/xe/xen-guest-agent/package.nix
+++ b/pkgs/by-name/xe/xen-guest-agent/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   xen,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "xen-guest-agent";
   version = "0.4.0-unstable-2024-05-31";
 
diff --git a/pkgs/by-name/xf/xfitter/package.nix b/pkgs/by-name/xf/xfitter/package.nix
index 12e0a0e8468e..821676260249 100644
--- a/pkgs/by-name/xf/xfitter/package.nix
+++ b/pkgs/by-name/xf/xfitter/package.nix
@@ -21,7 +21,7 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xfitter";
   version = "2.2.0";
 
diff --git a/pkgs/by-name/xi/xidel/package.nix b/pkgs/by-name/xi/xidel/package.nix
index baa40e93ee7e..0566fe68b5d8 100644
--- a/pkgs/by-name/xi/xidel/package.nix
+++ b/pkgs/by-name/xi/xidel/package.nix
@@ -38,7 +38,7 @@ let
     hash = "sha256-x0AjOTa1g7gJOR2iBO76yBt1kzcRNujHRUsq5QOlfP0=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xidel";
   version = "unstable-2022-11-01";
 
diff --git a/pkgs/by-name/xk/xkcd-font/package.nix b/pkgs/by-name/xk/xkcd-font/package.nix
index eb80b112bb04..6635cc62fd9a 100644
--- a/pkgs/by-name/xk/xkcd-font/package.nix
+++ b/pkgs/by-name/xk/xkcd-font/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "xkcd-font";
   version = "unstable-2017-08-24";
 
diff --git a/pkgs/by-name/xm/xmcp/package.nix b/pkgs/by-name/xm/xmcp/package.nix
index 17ae3413f968..26f4dcf7a5db 100644
--- a/pkgs/by-name/xm/xmcp/package.nix
+++ b/pkgs/by-name/xm/xmcp/package.nix
@@ -5,7 +5,7 @@
   libX11,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xmcp";
   version = "unstable-2020-10-10";
 
diff --git a/pkgs/by-name/xm/xmountains/package.nix b/pkgs/by-name/xm/xmountains/package.nix
index 2a7e846b70c7..4f242f712f3c 100644
--- a/pkgs/by-name/xm/xmountains/package.nix
+++ b/pkgs/by-name/xm/xmountains/package.nix
@@ -5,7 +5,7 @@
   xorg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xmountains";
   version = "2.10";
 
diff --git a/pkgs/by-name/xp/xpwn/package.nix b/pkgs/by-name/xp/xpwn/package.nix
index 82d08db686ff..16d78b2c2f3f 100644
--- a/pkgs/by-name/xp/xpwn/package.nix
+++ b/pkgs/by-name/xp/xpwn/package.nix
@@ -10,7 +10,7 @@
   openssl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xpwn";
   version = "0.5.8git";
 
diff --git a/pkgs/by-name/xs/xspim/package.nix b/pkgs/by-name/xs/xspim/package.nix
index 2b00919d714e..52bb7bb7aa2e 100644
--- a/pkgs/by-name/xs/xspim/package.nix
+++ b/pkgs/by-name/xs/xspim/package.nix
@@ -8,7 +8,7 @@
   xorg,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "xspim";
   version = "9.1.22";
 
diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
index 0c68556eb012..c07038cd4374 100644
--- a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
+++ b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "yanone-kaffeesatz";
   version = "2004";
 
diff --git a/pkgs/by-name/ye/yersinia/package.nix b/pkgs/by-name/ye/yersinia/package.nix
index 4c190e864645..c0c809ace1f2 100644
--- a/pkgs/by-name/ye/yersinia/package.nix
+++ b/pkgs/by-name/ye/yersinia/package.nix
@@ -14,7 +14,7 @@
   enableAdmin ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "yersinia";
   version = "unstable-2022-11-20";
 
diff --git a/pkgs/by-name/ye/yeshup/package.nix b/pkgs/by-name/ye/yeshup/package.nix
index 6d3e5168badd..b991b75b1752 100644
--- a/pkgs/by-name/ye/yeshup/package.nix
+++ b/pkgs/by-name/ye/yeshup/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "yeshup";
   version = "unstable-2013-10-29";
 
diff --git a/pkgs/by-name/ye/yex-lang/package.nix b/pkgs/by-name/ye/yex-lang/package.nix
index 7fed29ef4f03..401a384468de 100644
--- a/pkgs/by-name/ye/yex-lang/package.nix
+++ b/pkgs/by-name/ye/yex-lang/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "yex-lang";
   version = "0.pre+date=2022-05-10";
 
diff --git a/pkgs/by-name/za/zalgo/package.nix b/pkgs/by-name/za/zalgo/package.nix
index 7d47bf5bc292..94486eeca1a3 100644
--- a/pkgs/by-name/za/zalgo/package.nix
+++ b/pkgs/by-name/za/zalgo/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zalgo";
   version = "unstable-2020-08-26";
 
diff --git a/pkgs/by-name/zd/zdelta/package.nix b/pkgs/by-name/zd/zdelta/package.nix
index c84cd85f679c..fd0cf1ae08b4 100644
--- a/pkgs/by-name/zd/zdelta/package.nix
+++ b/pkgs/by-name/zd/zdelta/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zdelta";
   version = "2.1";
 
diff --git a/pkgs/by-name/ze/zenstates/package.nix b/pkgs/by-name/ze/zenstates/package.nix
index b824fbc74cea..ea07fc018122 100644
--- a/pkgs/by-name/ze/zenstates/package.nix
+++ b/pkgs/by-name/ze/zenstates/package.nix
@@ -27,7 +27,7 @@
   fetchFromGitHub,
   python3,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zenstates";
   version = "0.0.1";
 
diff --git a/pkgs/by-name/ze/zeyple/package.nix b/pkgs/by-name/ze/zeyple/package.nix
index 48f3109b278d..7bf788f6ea8d 100644
--- a/pkgs/by-name/ze/zeyple/package.nix
+++ b/pkgs/by-name/ze/zeyple/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "zeyple";
   version = "unstable-2021-04-10";
 
diff --git a/pkgs/by-name/zi/zi/package.nix b/pkgs/by-name/zi/zi/package.nix
index 3e1cf74ef5a5..4163bb3f3479 100644
--- a/pkgs/by-name/zi/zi/package.nix
+++ b/pkgs/by-name/zi/zi/package.nix
@@ -5,7 +5,7 @@
   stdenvNoCC,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "zi";
   version = "unstable-2022-04-09";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/zo/zotero-translation-server/package.nix b/pkgs/by-name/zo/zotero-translation-server/package.nix
index b6c5f45be9d7..a8161ec256b5 100644
--- a/pkgs/by-name/zo/zotero-translation-server/package.nix
+++ b/pkgs/by-name/zo/zotero-translation-server/package.nix
@@ -5,7 +5,7 @@
   nodejs,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage {
   pname = "zotero-translation-server";
   version = "unstable-2023-07-13";
 
diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
index 5e82bff79695..d0f825f91367 100644
--- a/pkgs/by-name/zo/zotify/package.nix
+++ b/pkgs/by-name/zo/zotify/package.nix
@@ -3,7 +3,7 @@
   python3Packages,
   lib,
 }:
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "zotify";
   version = "0.6.13";
 
diff --git a/pkgs/by-name/zs/zsa-udev-rules/package.nix b/pkgs/by-name/zs/zsa-udev-rules/package.nix
index cb54d4a83321..d862e347a6d5 100644
--- a/pkgs/by-name/zs/zsa-udev-rules/package.nix
+++ b/pkgs/by-name/zs/zsa-udev-rules/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zsa-udev-rules";
   version = "unstable-2023-11-30";
 
diff --git a/pkgs/by-name/zs/zsh-bd/package.nix b/pkgs/by-name/zs/zsh-bd/package.nix
index 1cbaa7cf6def..843ffc135ca5 100644
--- a/pkgs/by-name/zs/zsh-bd/package.nix
+++ b/pkgs/by-name/zs/zsh-bd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zsh-bd";
   version = "2018-07-04";
 
diff --git a/pkgs/by-name/zs/zsh-better-npm-completion/package.nix b/pkgs/by-name/zs/zsh-better-npm-completion/package.nix
index fd9e87b67722..d2c79b3b77d7 100644
--- a/pkgs/by-name/zs/zsh-better-npm-completion/package.nix
+++ b/pkgs/by-name/zs/zsh-better-npm-completion/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zsh-better-npm-completion";
   version = "unstable-2019-11-19";
 
diff --git a/pkgs/by-name/zs/zsh-clipboard/package.nix b/pkgs/by-name/zs/zsh-clipboard/package.nix
index 312731e7cb16..d304fee26992 100644
--- a/pkgs/by-name/zs/zsh-clipboard/package.nix
+++ b/pkgs/by-name/zs/zsh-clipboard/package.nix
@@ -1,6 +1,6 @@
 { stdenv, lib }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zsh-clipboard";
   version = "1.0";
 
diff --git a/pkgs/by-name/zs/zsh-history/package.nix b/pkgs/by-name/zs/zsh-history/package.nix
index 2d8b12bc35c7..e9b7f80eb0d6 100644
--- a/pkgs/by-name/zs/zsh-history/package.nix
+++ b/pkgs/by-name/zs/zsh-history/package.nix
@@ -6,7 +6,7 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "zsh-history";
   version = "2019-12-10";
 
diff --git a/pkgs/by-name/zs/zsh-prezto/package.nix b/pkgs/by-name/zs/zsh-prezto/package.nix
index 4a6a88edad40..24cee8ebfe7c 100644
--- a/pkgs/by-name/zs/zsh-prezto/package.nix
+++ b/pkgs/by-name/zs/zsh-prezto/package.nix
@@ -6,7 +6,7 @@
   bash,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zsh-prezto";
   version = "0-unstable-2025-01-10";
 
diff --git a/pkgs/by-name/zs/zsh-z/package.nix b/pkgs/by-name/zs/zsh-z/package.nix
index c11cf5c51888..b7b303ce3509 100644
--- a/pkgs/by-name/zs/zsh-z/package.nix
+++ b/pkgs/by-name/zs/zsh-z/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "zsh-z";
   version = "unstable-2021-02-15";
 
diff --git a/pkgs/by-name/zt/zthrottle/package.nix b/pkgs/by-name/zt/zthrottle/package.nix
index 611b6b876f9a..14dedae7070f 100644
--- a/pkgs/by-name/zt/zthrottle/package.nix
+++ b/pkgs/by-name/zt/zthrottle/package.nix
@@ -5,7 +5,7 @@
   zsh,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "zthrottle";
   version = "unstable-2017-7-24";
 
