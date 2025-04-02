From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] various: fix missing libX11 after SDL2 replacement
Date: Wed, 02 Apr 2025 14:45:39 +0000
Message-ID: <395499.c2772799221@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499#issuecomment-2772799221
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Packages that actually need this change:

Checkmark: [x] needed
Crossed: ~~not needed~~

- [ ] ~~pkgs/applications/audio/ft2-clone/default.nix~~
- [x] pkgs/applications/audio/schismtracker/default.nix
- [x] pkgs/applications/editors/libresprite/default.nix
- [ ] ~~pkgs/applications/emulators/dosbox-x/default.nix~~
- [ ] ~~pkgs/applications/emulators/mame/default.nix~~
- [x] pkgs/applications/graphics/vengi-tools/default.nix
- [x] pkgs/applications/networking/browsers/lagrange/default.nix
- [ ] ~~pkgs/applications/terminal-emulators/mlterm/default.nix~~
- [ ] ~~pkgs/applications/virtualization/qemu/default.nix~~
- [x] pkgs/by-name/ar/aranym/package.nix
- [ ] ~~pkgs/by-name/ba/basiliskii/package.nix~~
- [ ] ~~pkgs/by-name/bs/bstone/package.nix~~
- [ ] **[broken on master]** pkgs/by-name/co/commandergenius/package.nix
- [ ] ~~pkgs/by-name/co/corsix-th/package.nix~~
- [x] pkgs/by-name/dh/dhewm3/package.nix
- [ ] ~~pkgs/by-name/do/dolphin-emu/package.nix~~
- [ ] ~~pkgs/by-name/do/doomretro/package.nix~~
- [ ] ~~pkgs/by-name/ds/dsda-doom/package.nix~~
- [ ] ~~pkgs/by-name/ed/eduke32/package.nix~~
- [ ] ~~pkgs/by-name/en/enigma/package.nix~~
- [ ] ~~pkgs/by-name/et/eternity/package.nix~~
- [x] **[Unfree]** pkgs/by-name/et/etlegacy-unwrapped/package.nix
- [x] pkgs/by-name/ez/ezquake/package.nix
- [x] pkgs/by-name/fl/flex-launcher/package.nix
- [ ] ~~pkgs/by-name/fl/flycast/package.nix~~
- [ ] ~~pkgs/by-name/fn/fna3d/package.nix~~
- [x] pkgs/by-name/fu/furnace/package.nix
- [x] pkgs/by-name/ge/gemrb/package.nix
- [x] pkgs/by-name/go/gource/package.nix
- [ ] ~~pkgs/by-name/gp/gpuvis/package.nix~~
- [ ] **[Fails to missing libGL]** pkgs/by-name/ir/ironwail/package.nix
- [ ] **[broken on master]** pkgs/by-name/ja/ja2-stracciatella/package.nix
- [ ] ~~pkgs/by-name/li/lightspark/package.nix~~
- [ ] ~~pkgs/by-name/li/lite/package.nix~~
- [x] pkgs/by-name/lo/logstalgia/package.nix
- [x] pkgs/by-name/ma/manaplus/package.nix
- [x] pkgs/by-name/me/megaglest/package.nix
- [ ] ~~pkgs/by-name/mo/monado/package.nix~~
- [ ] ~~pkgs/by-name/op/openboardview/package.nix~~
- [x] pkgs/by-name/op/openjk/package.nix
- [x] pkgs/by-name/op/openmsx/package.nix
- [x] pkgs/by-name/op/openrw/package.nix
- [x] pkgs/by-name/pp/ppsspp/package.nix
- [ ] ~~pkgs/by-name/pr/prboom-plus/package.nix~~
- [ ] **[missing libGL]** pkgs/by-name/pr/projectm-sdl-cpp/package.nix
- [ ] ~~pkgs/by-name/pt/pt2-clone/package.nix~~
- [ ] ~~pkgs/by-name/re/retroarch-bare/package.nix~~
- [ ] ~~pkgs/by-name/re/retrofe/package.nix~~
- [x] pkgs/by-name/ri/rigel-engine/package.nix
- [ ] ~~pkgs/by-name/ri/ringracers/package.nix~~
- [ ] ~~pkgs/by-name/rm/rmg/package.nix~~
- [ ] ~~pkgs/by-name/ro/rocksndiamonds/package.nix~~
- [ ] **[Broken, unknown reasons]** pkgs/by-name/rp/rpcs3/package.nix
- [ ] ~~pkgs/by-name/si/simple64/package.nix~~
- [ ] ~~pkgs/by-name/sr/srb2/package.nix~~
- [ ] ~~pkgs/by-name/sr/srb2kart/package.nix~~
- [ ] **[pysdl broken]** pkgs/by-name/st/steamos-devkit/package.nix
- [ ] ~~pkgs/by-name/su/suyu/package.nix~~
- [ ] ~~pkgs/by-name/sw/switchres/package.nix~~
- [ ] ~~pkgs/by-name/ta/tamatool/package.nix~~
- [x] pkgs/by-name/ta/tangerine/package.nix
- [ ] ~~pkgs/by-name/ta/taterclient-ddnet/package.nix~~
- [x] pkgs/by-name/tr/trigger-control/package.nix
- [ ] ~~pkgs/by-name/tu/tuxpaint/package.nix~~
- [ ] ~~pkgs/by-name/um/umr/package.nix~~
- [ ] **[Broken, unknown reason]** pkgs/by-name/vi/vivictpp/package.nix
- [ ] **[Slow Build, needs testing]** pkgs/by-name/vp/vpv/package.nix
- [x] **[Proprietary]** pkgs/by-name/wa/wargus/stratagus.nix
- [ ] ~~pkgs/by-name/wa/warzone2100/package.nix~~
- [ ] ~~pkgs/by-name/xe/xemu/package.nix~~
- [ ] ~~pkgs/by-name/xp/xpano/package.nix~~
- [x] pkgs/development/libraries/mlt/default.nix
- [ ] ~~pkgs/development/libraries/ogre/default.nix~~
- [ ] ~~pkgs/games/arx-libertatis/default.nix~~
- [ ] ~~pkgs/games/cataclysm-dda/common.nix~~
- [ ] ~~pkgs/games/dxx-rebirth/default.nix~~
- [x] pkgs/games/exult/default.nix
- [ ] ~~pkgs/games/freeciv/default.nix~~
- [ ] **[Missing libGL]** pkgs/games/fteqw/default.nix
- [ ] ~~pkgs/games/openttd/default.nix~~
- [ ] ~~pkgs/games/quakespasm/vulkan.nix~~
- [x] pkgs/games/scummvm/default.nix
- [x] pkgs/games/stuntrally/default.nix
- [x] pkgs/games/super-tux-kart/default.nix
- [ ] ~~pkgs/games/vcmi/default.nix~~
- [ ] ~~pkgs/games/wesnoth/default.nix~~
