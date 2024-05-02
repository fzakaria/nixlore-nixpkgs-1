From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: remove Exec=<absolute path> in desktop entries
Date: Thu, 02 May 2024 07:47:36 +0000
Message-ID: <308324.c2089826583@nixpkgs.nixlore.dev>
In-Reply-To: <308324@nixpkgs.nixlore.dev>
References: <308324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308324#issuecomment-2089826583
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the result of `grep -rl '\.desktop' pkgs | xargs grep -l 'Exec=$out'`. This of course does not include packages that use `makeDesktopItem`.

- [ ] ./applications/audio/renoise/default.nix                                                                           
- [ ] ./applications/blockchains/zecwallet-lite/default.nix                                                              
- [ ] ./applications/display-managers/lightdm-mini-greeter/default.nix                                                   
- [ ] ./applications/display-managers/lightdm-slick-greeter/default.nix                                                  
- [ ] ./applications/display-managers/lightdm-tiny-greeter/default.nix                                                   
- [ ] ./applications/display-managers/lightdm/gtk-greeter.nix                                                            
- [ ] ./applications/editors/lifeograph/default.nix                                                                      
- [ ] ./applications/editors/retext/default.nix                                                                          
- [ ] ./applications/emulators/cemu/default.nix                                                                          
- [ ] ./applications/graphics/figma-linux/default.nix                                                                    
- [ ] ./applications/graphics/imagej/default.nix                                                                         
- [ ] ./applications/graphics/pikopixel/default.nix                                                                      
- [ ] ./applications/graphics/qcomicbook/default.nix                                                                     
- [ ] ./applications/misc/barrier/default.nix                                                                            
- [ ] ./applications/misc/diffpdf/default.nix                                                                            
- [ ] ./applications/misc/electron-cash/default.nix                                                                      
- [ ] ./applications/misc/electrum/default.nix                                                                           
- [ ] ./applications/misc/electrum/grs.nix                                                                               
- [ ] ./applications/misc/electrum/ltc.nix                                                                               
- [ ] ./applications/misc/googleearth-pro/default.nix
- [ ] ./applications/misc/loxodo/default.nix
- [ ] ./applications/misc/masterpdfeditor4/default.nix
- [ ] ./applications/misc/redshift/default.nix
- [ ] ./applications/misc/todoist-electron/default.nix
- [ ] ./applications/misc/tpmmanager/default.nix
- [ ] ./applications/misc/veracrypt/default.nix
- [ ] ./applications/misc/flashprint/default.nix
- [ ] ./applications/misc/input-leap/default.nix
- [ ] ./applications/networking/instant-messengers/quaternion/default.nix
- [ ] ./applications/networking/instant-messengers/rocketchat-desktop/default.nix
- [ ] ./applications/networking/instant-messengers/zoom-us/default.nix
- [ ] ./applications/networking/mailreaders/mailspring/linux.nix
- [ ] ./applications/networking/mullvad-vpn/default.nix
- [ ] ./applications/networking/xpipe/default.nix
- [ ] ./applications/office/timeular/default.nix
- [ ] ./applications/office/ticktick/default.nix
- [ ] ./applications/science/math/scilab-bin/default.nix
- [ ] ./applications/terminal-emulators/stupidterm/default.nix
- [ ] ./applications/version-management/sparkleshare/default.nix
- [ ] ./applications/video/entangle/default.nix
- [ ] ./applications/video/kmplayer/default.nix
- [ ] ./applications/video/bilibili/default.nix
- [ ] ./desktops/gnome/apps/gnome-maps/default.nix
- [ ] ./desktops/gnome/misc/gnome-flashback/default.nix
- [ ] ./desktops/gnome/misc/gnome-panel/wrapper.nix
- [ ] ./desktops/gnome/misc/gnome-panel/default.nix
- [ ] ./desktops/mate/mate-session-manager/default.nix
- [ ] ./desktops/pantheon/desktop/elementary-greeter/default.nix
- [ ] ./desktops/plasma-5/3rdparty/addons/krunner-ssh.nix
- [ ] ./desktops/expidus/file-manager/default.nix
- [ ] ./desktops/expidus/calculator/default.nix
- [ ] ./development/compilers/mozart/binary.nix
- [ ] ./development/python-modules/bpython/default.nix                                                                   
- [ ] ./development/tools/analysis/hopper/default.nix
- [ ] ./development/tools/godot/4/default.nix
- [ ] ./development/tools/qtcreator/default.nix
- [ ] ./games/azimuth/default.nix
- [ ] ./games/cataclysm-dda/common.nix
- [ ] ./games/fltrator/default.nix 
- [ ] ./games/tuxpaint/default.nix 
- [ ] ./games/widelands/default.nix
- [ ] ./games/hase/default.nix
- [ ] ./games/gamepad-tool/default.nix
- [ ] ./tools/audio/headset-charge-indicator/default.nix
- [ ] ./tools/backup/httrack/qt.nix
- [ ] ./tools/bluetooth/blueberry/default.nix
- [ ] ./tools/graphics/nifskope/default.nix
- [ ] ./tools/inputmethods/fcitx5/with-addons.nix
- [ ] ./tools/misc/fclones/gui.nix 
- [ ] ./tools/misc/flexoptix-app/default.nix
- [ ] ./tools/misc/fsearch/default.nix
- [ ] ./tools/misc/yubikey-manager-qt/default.nix
- [ ] ./tools/networking/netbird/default.nix
- [ ] ./tools/security/nmap/qt.nix 
- [ ] ./tools/system/zps/default.nix
- [ ] ./tools/typesetting/tectonic/default.nix
- [ ] ./tools/wayland/waynergy/default.nix
- [ ] ./by-name/go/goldwarden/package.nix
- [ ] ./by-name/ma/masterpdfeditor/package.nix
- [ ] ./by-name/ta/tana/package.nix
- [ ] ./by-name/te/tetrio-desktop/package.nix
- [ ] ./by-name/ti/tilix/package.nix
- [ ] ./by-name/we/wechat-uos/package.nix
