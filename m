From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: 0.5.17 -> 0.5.18
Date: Fri, 06 Dec 2024 02:11:52 +0000
Message-ID: <361017.c2521934457@nixpkgs.nixlore.dev>
In-Reply-To: <361017@nixpkgs.nixlore.dev>
References: <361017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361017#issuecomment-2521934457
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361017`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- lutris
- lutris-free
- lutris-unwrapped
- lutris-unwrapped.dist

build log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/sbs1kcv9l2p0rgg3ffhfyp7rvffdpc6k-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/utils/meson_post_install.py
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation lutris-unwrapped-0.5.18: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'lutris/util/magic.py')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build/lib/lutris
copying lutris/style_manager.py -> build/lib/lutris
copying lutris/cache.py -> build/lib/lutris
copying lutris/runner_interpreter.py -> build/lib/lutris
copying lutris/__init__.py -> build/lib/lutris
copying lutris/exception_backstops.py -> build/lib/lutris
copying lutris/monitored_command.py -> build/lib/lutris
copying lutris/settings.py -> build/lib/lutris
copying lutris/game_actions.py -> build/lib/lutris
copying lutris/exceptions.py -> build/lib/lutris
copying lutris/game.py -> build/lib/lutris
copying lutris/startup.py -> build/lib/lutris
copying lutris/search_predicate.py -> build/lib/lutris
copying lutris/config.py -> build/lib/lutris
copying lutris/api.py -> build/lib/lutris
copying lutris/search.py -> build/lib/lutris
copying lutris/sysoptions.py -> build/lib/lutris
copying lutris/runtime.py -> build/lib/lutris
creating build/lib/lutris/database
copying lutris/database/__init__.py -> build/lib/lutris/database
copying lutris/database/saved_searches.py -> build/lib/lutris/database
copying lutris/database/games.py -> build/lib/lutris/database
copying lutris/database/services.py -> build/lib/lutris/database
copying lutris/database/sql.py -> build/lib/lutris/database
copying lutris/database/schema.py -> build/lib/lutris/database
copying lutris/database/categories.py -> build/lib/lutris/database
copying lutris/database/sources.py -> build/lib/lutris/database
creating build/lib/lutris/gui
copying lutris/gui/__init__.py -> build/lib/lutris/gui
copying lutris/gui/lutriswindow.py -> build/lib/lutris/gui
copying lutris/gui/addgameswindow.py -> build/lib/lutris/gui
copying lutris/gui/installerwindow.py -> build/lib/lutris/gui
copying lutris/gui/download_queue.py -> build/lib/lutris/gui
copying lutris/gui/application.py -> build/lib/lutris/gui
creating build/lib/lutris/gui/config
copying lutris/gui/config/base_config_box.py -> build/lib/lutris/gui/config
copying lutris/gui/config/runner_box.py -> build/lib/lutris/gui/config
copying lutris/gui/config/services_box.py -> build/lib/lutris/gui/config
copying lutris/gui/config/__init__.py -> build/lib/lutris/gui/config
copying lutris/gui/config/accounts_box.py -> build/lib/lutris/gui/config
copying lutris/gui/config/boxes.py -> build/lib/lutris/gui/config
copying lutris/gui/config/sysinfo_box.py -> build/lib/lutris/gui/config
copying lutris/gui/config/edit_game_categories.py -> build/lib/lutris/gui/config
copying lutris/gui/config/preferences_dialog.py -> build/lib/lutris/gui/config
copying lutris/gui/config/add_game_dialog.py -> build/lib/lutris/gui/config
copying lutris/gui/config/preferences_box.py -> build/lib/lutris/gui/config
copying lutris/gui/config/edit_game.py -> build/lib/lutris/gui/config
copying lutris/gui/config/runner.py -> build/lib/lutris/gui/config
copying lutris/gui/config/game_common.py -> build/lib/lutris/gui/config
copying lutris/gui/config/edit_saved_search.py -> build/lib/lutris/gui/config
copying lutris/gui/config/storage_box.py -> build/lib/lutris/gui/config
copying lutris/gui/config/updates_box.py -> build/lib/lutris/gui/config
copying lutris/gui/config/edit_category_games.py -> build/lib/lutris/gui/config
copying lutris/gui/config/runners_box.py -> build/lib/lutris/gui/config
creating build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/log.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/cache.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/delegates.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/__init__.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/game_import.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/move_game.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/webconnect_dialog.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/runner_install.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/download.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/issue.py -> build/lib/lutris/gui/dialogs
copying lutris/gui/dialogs/uninstall_dialog.py -> build/lib/lutris/gui/dialogs
creating build/lib/lutris/gui/installer
copying lutris/gui/installer/file_box.py -> build/lib/lutris/gui/installer
copying lutris/gui/installer/script_picker.py -> build/lib/lutris/gui/installer
copying lutris/gui/installer/__init__.py -> build/lib/lutris/gui/installer
copying lutris/gui/installer/files_box.py -> build/lib/lutris/gui/installer
copying lutris/gui/installer/widgets.py -> build/lib/lutris/gui/installer
copying lutris/gui/installer/script_box.py -> build/lib/lutris/gui/installer
creating build/lib/lutris/gui/views
copying lutris/gui/views/__init__.py -> build/lib/lutris/gui/views
copying lutris/gui/views/list.py -> build/lib/lutris/gui/views
copying lutris/gui/views/media_loader.py -> build/lib/lutris/gui/views
copying lutris/gui/views/store_item.py -> build/lib/lutris/gui/views
copying lutris/gui/views/grid.py -> build/lib/lutris/gui/views
copying lutris/gui/views/store.py -> build/lib/lutris/gui/views
copying lutris/gui/views/base.py -> build/lib/lutris/gui/views
creating build/lib/lutris/gui/widgets
copying lutris/gui/widgets/contextual_menu.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/status_icon.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/common.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/cellrenderers.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/__init__.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/utils.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/gi_composites.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/download_collection_progress_box.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/window.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/download_progress_box.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/notifications.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/navigation_stack.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/game_bar.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/log_text_view.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/searchable_combobox.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/sidebar.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/scaled_image.py -> build/lib/lutris/gui/widgets
copying lutris/gui/widgets/progress_box.py -> build/lib/lutris/gui/widgets
creating build/lib/lutris/installer
copying lutris/installer/steam_installer.py -> build/lib/lutris/installer
copying lutris/installer/interpreter.py -> build/lib/lutris/installer
copying lutris/installer/errors.py -> build/lib/lutris/installer
copying lutris/installer/commands.py -> build/lib/lutris/installer
copying lutris/installer/installer_file.py -> build/lib/lutris/installer
copying lutris/installer/__init__.py -> build/lib/lutris/installer
copying lutris/installer/installer_file_collection.py -> build/lib/lutris/installer
copying lutris/installer/installer.py -> build/lib/lutris/installer
creating build/lib/lutris/migrations
copying lutris/migrations/migrate_steam_appids.py -> build/lib/lutris/migrations
copying lutris/migrations/retrieve_discord_appids.py -> build/lib/lutris/migrations
copying lutris/migrations/__init__.py -> build/lib/lutris/migrations
copying lutris/migrations/migrate_hidden_category.py -> build/lib/lutris/migrations
copying lutris/migrations/mess_to_mame.py -> build/lib/lutris/migrations
copying lutris/migrations/migrate_sortname.py -> build/lib/lutris/migrations
copying lutris/migrations/migrate_banners.py -> build/lib/lutris/migrations
copying lutris/migrations/migrate_hidden_ids.py -> build/lib/lutris/migrations
creating build/lib/lutris/runners
copying lutris/runners/vita3k.py -> build/lib/lutris/runners
copying lutris/runners/o2em.py -> build/lib/lutris/runners
copying lutris/runners/linux.py -> build/lib/lutris/runners
copying lutris/runners/reicast.py -> build/lib/lutris/runners
copying lutris/runners/easyrpg.py -> build/lib/lutris/runners
copying lutris/runners/steam.py -> build/lib/lutris/runners
copying lutris/runners/scummvm.py -> build/lib/lutris/runners
copying lutris/runners/wine.py -> build/lib/lutris/runners
copying lutris/runners/flatpak.py -> build/lib/lutris/runners
copying lutris/runners/__init__.py -> build/lib/lutris/runners
copying lutris/runners/json.py -> build/lib/lutris/runners
copying lutris/runners/yuzu.py -> build/lib/lutris/runners
copying lutris/runners/osmose.py -> build/lib/lutris/runners
copying lutris/runners/rpcs3.py -> build/lib/lutris/runners
copying lutris/runners/cemu.py -> build/lib/lutris/runners
copying lutris/runners/mednafen.py -> build/lib/lutris/runners
copying lutris/runners/openmsx.py -> build/lib/lutris/runners
copying lutris/runners/duckstation.py -> build/lib/lutris/runners
copying lutris/runners/dolphin.py -> build/lib/lutris/runners
copying lutris/runners/mupen64plus.py -> build/lib/lutris/runners
copying lutris/runners/fsuae.py -> build/lib/lutris/runners
copying lutris/runners/redream.py -> build/lib/lutris/runners
copying lutris/runners/jzintv.py -> build/lib/lutris/runners
copying lutris/runners/runner.py -> build/lib/lutris/runners
copying lutris/runners/hatari.py -> build/lib/lutris/runners
copying lutris/runners/ryujinx.py -> build/lib/lutris/runners
copying lutris/runners/dosbox.py -> build/lib/lutris/runners
copying lutris/runners/mame.py -> build/lib/lutris/runners
copying lutris/runners/web.py -> build/lib/lutris/runners
copying lutris/runners/libretro.py -> build/lib/lutris/runners
copying lutris/runners/pico8.py -> build/lib/lutris/runners
copying lutris/runners/atari800.py -> build/lib/lutris/runners
copying lutris/runners/zdoom.py -> build/lib/lutris/runners
copying lutris/runners/xemu.py -> build/lib/lutris/runners
copying lutris/runners/pcsx2.py -> build/lib/lutris/runners
copying lutris/runners/snes9x.py -> build/lib/lutris/runners
copying lutris/runners/vice.py -> build/lib/lutris/runners
creating build/lib/lutris/runners/commands
copying lutris/runners/commands/wine.py -> build/lib/lutris/runners/commands
copying lutris/runners/commands/__init__.py -> build/lib/lutris/runners/commands
copying lutris/runners/commands/dosbox.py -> build/lib/lutris/runners/commands
creating build/lib/lutris/scanners
copying lutris/scanners/tosec.py -> build/lib/lutris/scanners
copying lutris/scanners/retroarch.py -> build/lib/lutris/scanners
copying lutris/scanners/__init__.py -> build/lib/lutris/scanners
copying lutris/scanners/default_installers.py -> build/lib/lutris/scanners
copying lutris/scanners/lutris.py -> build/lib/lutris/scanners
creating build/lib/lutris/services
copying lutris/services/steam.py -> build/lib/lutris/services
copying lutris/services/service_game.py -> build/lib/lutris/services
copying lutris/services/scummvm.py -> build/lib/lutris/services
copying lutris/services/gog.py -> build/lib/lutris/services
copying lutris/services/__init__.py -> build/lib/lutris/services
copying lutris/services/service_media.py -> build/lib/lutris/services
copying lutris/services/amazon.py -> build/lib/lutris/services
copying lutris/services/humblebundle.py -> build/lib/lutris/services
copying lutris/services/egs.py -> build/lib/lutris/services
copying lutris/services/flathub.py -> build/lib/lutris/services
copying lutris/services/dolphin.py -> build/lib/lutris/services
copying lutris/services/xdg.py -> build/lib/lutris/services
copying lutris/services/battlenet.py -> build/lib/lutris/services
copying lutris/services/ubisoft.py -> build/lib/lutris/services
copying lutris/services/ea_app.py -> build/lib/lutris/services
copying lutris/services/itchio.py -> build/lib/lutris/services
copying lutris/services/mame.py -> build/lib/lutris/services
copying lutris/services/lutris.py -> build/lib/lutris/services
copying lutris/services/base.py -> build/lib/lutris/services
copying lutris/services/steamwindows.py -> build/lib/lutris/services
creating build/lib/lutris/util
copying lutris/util/process.py -> build/lib/lutris/util
copying lutris/util/linux.py -> build/lib/lutris/util
copying lutris/util/urlhandler.py -> build/lib/lutris/util
copying lutris/util/jobs.py -> build/lib/lutris/util
copying lutris/util/shell.py -> build/lib/lutris/util
copying lutris/util/log.py -> build/lib/lutris/util
copying lutris/util/flatpak.py -> build/lib/lutris/util
copying lutris/util/gog.py -> build/lib/lutris/util
copying lutris/util/busy.py -> build/lib/lutris/util
copying lutris/util/__init__.py -> build/lib/lutris/util
copying lutris/util/extract.py -> build/lib/lutris/util
copying lutris/util/datapath.py -> build/lib/lutris/util
copying lutris/util/settings.py -> build/lib/lutris/util
copying lutris/util/system.py -> build/lib/lutris/util
copying lutris/util/strings.py -> build/lib/lutris/util
copying lutris/util/display.py -> build/lib/lutris/util
copying lutris/util/downloader.py -> build/lib/lutris/util
copying lutris/util/savesync.py -> build/lib/lutris/util
copying lutris/util/yaml.py -> build/lib/lutris/util
copying lutris/util/xdgshortcuts.py -> build/lib/lutris/util
copying lutris/util/dolphin.py -> build/lib/lutris/util
copying lutris/util/timer.py -> build/lib/lutris/util
copying lutris/util/library_sync.py -> build/lib/lutris/util
copying lutris/util/gamecontrollerdb.py -> build/lib/lutris/util
copying lutris/util/magic.py -> build/lib/lutris/util
copying lutris/util/portals.py -> build/lib/lutris/util
copying lutris/util/cookies.py -> build/lib/lutris/util
copying lutris/util/test_config.py -> build/lib/lutris/util
copying lutris/util/resources.py -> build/lib/lutris/util
copying lutris/util/fileio.py -> build/lib/lutris/util
copying lutris/util/moddb.py -> build/lib/lutris/util
copying lutris/util/joypad.py -> build/lib/lutris/util
copying lutris/util/nvidia.py -> build/lib/lutris/util
copying lutris/util/process_watcher.py -> build/lib/lutris/util
copying lutris/util/libretro.py -> build/lib/lutris/util
copying lutris/util/tokenization.py -> build/lib/lutris/util
copying lutris/util/game_finder.py -> build/lib/lutris/util
copying lutris/util/i18n.py -> build/lib/lutris/util
copying lutris/util/path_cache.py -> build/lib/lutris/util
copying lutris/util/http.py -> build/lib/lutris/util
creating build/lib/lutris/util/amazon
copying lutris/util/amazon/sds_proto2.py -> build/lib/lutris/util/amazon
copying lutris/util/amazon/__init__.py -> build/lib/lutris/util/amazon
copying lutris/util/amazon/protobuf_decoder.py -> build/lib/lutris/util/amazon
creating build/lib/lutris/util/battlenet
copying lutris/util/battlenet/definitions.py -> build/lib/lutris/util/battlenet
copying lutris/util/battlenet/__init__.py -> build/lib/lutris/util/battlenet
copying lutris/util/battlenet/product_db_pb2.py -> build/lib/lutris/util/battlenet
creating build/lib/lutris/util/discord
copying lutris/util/discord/client.py -> build/lib/lutris/util/discord
copying lutris/util/discord/__init__.py -> build/lib/lutris/util/discord
copying lutris/util/discord/rpc.py -> build/lib/lutris/util/discord
copying lutris/util/discord/base.py -> build/lib/lutris/util/discord
creating build/lib/lutris/util/dolphin
copying lutris/util/dolphin/__init__.py -> build/lib/lutris/util/dolphin
copying lutris/util/dolphin/cache_reader.py -> build/lib/lutris/util/dolphin
creating build/lib/lutris/util/egs
copying lutris/util/egs/__init__.py -> build/lib/lutris/util/egs
copying lutris/util/egs/egs_launcher.py -> build/lib/lutris/util/egs
creating build/lib/lutris/util/graphics
copying lutris/util/graphics/vkquery.py -> build/lib/lutris/util/graphics
copying lutris/util/graphics/xrandr.py -> build/lib/lutris/util/graphics
copying lutris/util/graphics/__init__.py -> build/lib/lutris/util/graphics
copying lutris/util/graphics/glxinfo.py -> build/lib/lutris/util/graphics
copying lutris/util/graphics/gpu.py -> build/lib/lutris/util/graphics
copying lutris/util/graphics/xephyr.py -> build/lib/lutris/util/graphics
copying lutris/util/graphics/displayconfig.py -> build/lib/lutris/util/graphics
copying lutris/util/graphics/drivers.py -> build/lib/lutris/util/graphics
creating build/lib/lutris/util/mame
copying lutris/util/mame/ini.py -> build/lib/lutris/util/mame
copying lutris/util/mame/__init__.py -> build/lib/lutris/util/mame
copying lutris/util/mame/database.py -> build/lib/lutris/util/mame
creating build/lib/lutris/util/steam
copying lutris/util/steam/steamid.py -> build/lib/lutris/util/steam
copying lutris/util/steam/log.py -> build/lib/lutris/util/steam
copying lutris/util/steam/__init__.py -> build/lib/lutris/util/steam
copying lutris/util/steam/watcher.py -> build/lib/lutris/util/steam
copying lutris/util/steam/vdfutils.py -> build/lib/lutris/util/steam
copying lutris/util/steam/config.py -> build/lib/lutris/util/steam
copying lutris/util/steam/appmanifest.py -> build/lib/lutris/util/steam
copying lutris/util/steam/shortcut.py -> build/lib/lutris/util/steam
creating build/lib/lutris/util/steam/vdf
copying lutris/util/steam/vdf/vdict.py -> build/lib/lutris/util/steam/vdf
copying lutris/util/steam/vdf/__init__.py -> build/lib/lutris/util/steam/vdf
creating build/lib/lutris/util/retroarch
copying lutris/util/retroarch/core_config.py -> build/lib/lutris/util/retroarch
creating build/lib/lutris/util/ubisoft
copying lutris/util/ubisoft/client.py -> build/lib/lutris/util/ubisoft
copying lutris/util/ubisoft/parser.py -> build/lib/lutris/util/ubisoft
copying lutris/util/ubisoft/helpers.py -> build/lib/lutris/util/ubisoft
copying lutris/util/ubisoft/consts.py -> build/lib/lutris/util/ubisoft
creating build/lib/lutris/util/wine
copying lutris/util/wine/prefix.py -> build/lib/lutris/util/wine
copying lutris/util/wine/wine.py -> build/lib/lutris/util/wine
copying lutris/util/wine/__init__.py -> build/lib/lutris/util/wine
copying lutris/util/wine/proton.py -> build/lib/lutris/util/wine
copying lutris/util/wine/cabinstall.py -> build/lib/lutris/util/wine
copying lutris/util/wine/d3d_extras.py -> build/lib/lutris/util/wine
copying lutris/util/wine/extract_icon.py -> build/lib/lutris/util/wine
copying lutris/util/wine/fsync.py -> build/lib/lutris/util/wine
copying lutris/util/wine/vkd3d.py -> build/lib/lutris/util/wine
copying lutris/util/wine/dxvk.py -> build/lib/lutris/util/wine
copying lutris/util/wine/registry.py -> build/lib/lutris/util/wine
copying lutris/util/wine/dxvk_nvapi.py -> build/lib/lutris/util/wine
copying lutris/util/wine/dll_manager.py -> build/lib/lutris/util/wine
copying lutris/util/wine/dgvoodoo2.py -> build/lib/lutris/util/wine
running build_scripts
creating build/scripts-3.12
copying and adjusting bin/lutris -> build/scripts-3.12
changing mode of build/scripts-3.12/lutris from 644 to 755
/nix/store/h25lasfc88hing94ks429x393chr9jci-python3.12-setuptools-75.1.1/lib/python3.12/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/lutris
copying build/lib/lutris/style_manager.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/cache.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/runner_interpreter.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/exception_backstops.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/monitored_command.py -> build/bdist.linux-x86_64/wheel/./lutris
creating build/bdist.linux-x86_64/wheel/lutris/scanners
copying build/lib/lutris/scanners/tosec.py -> build/bdist.linux-x86_64/wheel/./lutris/scanners
copying build/lib/lutris/scanners/retroarch.py -> build/bdist.linux-x86_64/wheel/./lutris/scanners
copying build/lib/lutris/scanners/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/scanners
copying build/lib/lutris/scanners/default_installers.py -> build/bdist.linux-x86_64/wheel/./lutris/scanners
copying build/lib/lutris/scanners/lutris.py -> build/bdist.linux-x86_64/wheel/./lutris/scanners
copying build/lib/lutris/settings.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/game_actions.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/exceptions.py -> build/bdist.linux-x86_64/wheel/./lutris
creating build/bdist.linux-x86_64/wheel/lutris/util
copying build/lib/lutris/util/process.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/linux.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/urlhandler.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/jobs.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/shell.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/log.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/flatpak.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/gog.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/busy.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util
creating build/bdist.linux-x86_64/wheel/lutris/util/retroarch
copying build/lib/lutris/util/retroarch/core_config.py -> build/bdist.linux-x86_64/wheel/./lutris/util/retroarch
copying build/lib/lutris/util/extract.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/datapath.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/settings.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/system.py -> build/bdist.linux-x86_64/wheel/./lutris/util
creating build/bdist.linux-x86_64/wheel/lutris/util/mame
copying build/lib/lutris/util/mame/ini.py -> build/bdist.linux-x86_64/wheel/./lutris/util/mame
copying build/lib/lutris/util/mame/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/mame
copying build/lib/lutris/util/mame/database.py -> build/bdist.linux-x86_64/wheel/./lutris/util/mame
creating build/bdist.linux-x86_64/wheel/lutris/util/graphics
copying build/lib/lutris/util/graphics/vkquery.py -> build/bdist.linux-x86_64/wheel/./lutris/util/graphics
copying build/lib/lutris/util/graphics/xrandr.py -> build/bdist.linux-x86_64/wheel/./lutris/util/graphics
copying build/lib/lutris/util/graphics/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/graphics
copying build/lib/lutris/util/graphics/glxinfo.py -> build/bdist.linux-x86_64/wheel/./lutris/util/graphics
copying build/lib/lutris/util/graphics/gpu.py -> build/bdist.linux-x86_64/wheel/./lutris/util/graphics
copying build/lib/lutris/util/graphics/xephyr.py -> build/bdist.linux-x86_64/wheel/./lutris/util/graphics
copying build/lib/lutris/util/graphics/displayconfig.py -> build/bdist.linux-x86_64/wheel/./lutris/util/graphics
copying build/lib/lutris/util/graphics/drivers.py -> build/bdist.linux-x86_64/wheel/./lutris/util/graphics
creating build/bdist.linux-x86_64/wheel/lutris/util/egs
copying build/lib/lutris/util/egs/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/egs
copying build/lib/lutris/util/egs/egs_launcher.py -> build/bdist.linux-x86_64/wheel/./lutris/util/egs
copying build/lib/lutris/util/strings.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/display.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/downloader.py -> build/bdist.linux-x86_64/wheel/./lutris/util
creating build/bdist.linux-x86_64/wheel/lutris/util/discord
copying build/lib/lutris/util/discord/client.py -> build/bdist.linux-x86_64/wheel/./lutris/util/discord
copying build/lib/lutris/util/discord/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/discord
copying build/lib/lutris/util/discord/rpc.py -> build/bdist.linux-x86_64/wheel/./lutris/util/discord
copying build/lib/lutris/util/discord/base.py -> build/bdist.linux-x86_64/wheel/./lutris/util/discord
creating build/bdist.linux-x86_64/wheel/lutris/util/wine
copying build/lib/lutris/util/wine/prefix.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/wine.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/proton.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/cabinstall.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/d3d_extras.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/extract_icon.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/fsync.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/vkd3d.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/dxvk.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/registry.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/dxvk_nvapi.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/dll_manager.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/wine/dgvoodoo2.py -> build/bdist.linux-x86_64/wheel/./lutris/util/wine
copying build/lib/lutris/util/savesync.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/yaml.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/xdgshortcuts.py -> build/bdist.linux-x86_64/wheel/./lutris/util
creating build/bdist.linux-x86_64/wheel/lutris/util/battlenet
copying build/lib/lutris/util/battlenet/definitions.py -> build/bdist.linux-x86_64/wheel/./lutris/util/battlenet
copying build/lib/lutris/util/battlenet/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/battlenet
copying build/lib/lutris/util/battlenet/product_db_pb2.py -> build/bdist.linux-x86_64/wheel/./lutris/util/battlenet
copying build/lib/lutris/util/dolphin.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/timer.py -> build/bdist.linux-x86_64/wheel/./lutris/util
creating build/bdist.linux-x86_64/wheel/lutris/util/dolphin
copying build/lib/lutris/util/dolphin/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/dolphin
copying build/lib/lutris/util/dolphin/cache_reader.py -> build/bdist.linux-x86_64/wheel/./lutris/util/dolphin
copying build/lib/lutris/util/library_sync.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/gamecontrollerdb.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/magic.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/portals.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/cookies.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/test_config.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/resources.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/fileio.py -> build/bdist.linux-x86_64/wheel/./lutris/util
creating build/bdist.linux-x86_64/wheel/lutris/util/steam
copying build/lib/lutris/util/steam/steamid.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam
copying build/lib/lutris/util/steam/log.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam
copying build/lib/lutris/util/steam/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam
copying build/lib/lutris/util/steam/watcher.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam
copying build/lib/lutris/util/steam/vdfutils.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam
copying build/lib/lutris/util/steam/config.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam
creating build/bdist.linux-x86_64/wheel/lutris/util/steam/vdf
copying build/lib/lutris/util/steam/vdf/vdict.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam/vdf
copying build/lib/lutris/util/steam/vdf/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam/vdf
copying build/lib/lutris/util/steam/appmanifest.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam
copying build/lib/lutris/util/steam/shortcut.py -> build/bdist.linux-x86_64/wheel/./lutris/util/steam
copying build/lib/lutris/util/moddb.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/joypad.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/nvidia.py -> build/bdist.linux-x86_64/wheel/./lutris/util
creating build/bdist.linux-x86_64/wheel/lutris/util/amazon
copying build/lib/lutris/util/amazon/sds_proto2.py -> build/bdist.linux-x86_64/wheel/./lutris/util/amazon
copying build/lib/lutris/util/amazon/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/util/amazon
copying build/lib/lutris/util/amazon/protobuf_decoder.py -> build/bdist.linux-x86_64/wheel/./lutris/util/amazon
copying build/lib/lutris/util/process_watcher.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/libretro.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/tokenization.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/game_finder.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/i18n.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/path_cache.py -> build/bdist.linux-x86_64/wheel/./lutris/util
copying build/lib/lutris/util/http.py -> build/bdist.linux-x86_64/wheel/./lutris/util
creating build/bdist.linux-x86_64/wheel/lutris/util/ubisoft
copying build/lib/lutris/util/ubisoft/client.py -> build/bdist.linux-x86_64/wheel/./lutris/util/ubisoft
copying build/lib/lutris/util/ubisoft/parser.py -> build/bdist.linux-x86_64/wheel/./lutris/util/ubisoft
copying build/lib/lutris/util/ubisoft/helpers.py -> build/bdist.linux-x86_64/wheel/./lutris/util/ubisoft
copying build/lib/lutris/util/ubisoft/consts.py -> build/bdist.linux-x86_64/wheel/./lutris/util/ubisoft
creating build/bdist.linux-x86_64/wheel/lutris/migrations
copying build/lib/lutris/migrations/migrate_steam_appids.py -> build/bdist.linux-x86_64/wheel/./lutris/migrations
copying build/lib/lutris/migrations/retrieve_discord_appids.py -> build/bdist.linux-x86_64/wheel/./lutris/migrations
copying build/lib/lutris/migrations/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/migrations
copying build/lib/lutris/migrations/migrate_hidden_category.py -> build/bdist.linux-x86_64/wheel/./lutris/migrations
copying build/lib/lutris/migrations/mess_to_mame.py -> build/bdist.linux-x86_64/wheel/./lutris/migrations
copying build/lib/lutris/migrations/migrate_sortname.py -> build/bdist.linux-x86_64/wheel/./lutris/migrations
copying build/lib/lutris/migrations/migrate_banners.py -> build/bdist.linux-x86_64/wheel/./lutris/migrations
copying build/lib/lutris/migrations/migrate_hidden_ids.py -> build/bdist.linux-x86_64/wheel/./lutris/migrations
copying build/lib/lutris/game.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/startup.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/search_predicate.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/config.py -> build/bdist.linux-x86_64/wheel/./lutris
creating build/bdist.linux-x86_64/wheel/lutris/installer
copying build/lib/lutris/installer/steam_installer.py -> build/bdist.linux-x86_64/wheel/./lutris/installer
copying build/lib/lutris/installer/interpreter.py -> build/bdist.linux-x86_64/wheel/./lutris/installer
copying build/lib/lutris/installer/errors.py -> build/bdist.linux-x86_64/wheel/./lutris/installer
copying build/lib/lutris/installer/commands.py -> build/bdist.linux-x86_64/wheel/./lutris/installer
copying build/lib/lutris/installer/installer_file.py -> build/bdist.linux-x86_64/wheel/./lutris/installer
copying build/lib/lutris/installer/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/installer
copying build/lib/lutris/installer/installer_file_collection.py -> build/bdist.linux-x86_64/wheel/./lutris/installer
copying build/lib/lutris/installer/installer.py -> build/bdist.linux-x86_64/wheel/./lutris/installer
copying build/lib/lutris/api.py -> build/bdist.linux-x86_64/wheel/./lutris
copying build/lib/lutris/search.py -> build/bdist.linux-x86_64/wheel/./lutris
creating build/bdist.linux-x86_64/wheel/lutris/database
copying build/lib/lutris/database/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/database
copying build/lib/lutris/database/saved_searches.py -> build/bdist.linux-x86_64/wheel/./lutris/database
copying build/lib/lutris/database/games.py -> build/bdist.linux-x86_64/wheel/./lutris/database
copying build/lib/lutris/database/services.py -> build/bdist.linux-x86_64/wheel/./lutris/database
copying build/lib/lutris/database/sql.py -> build/bdist.linux-x86_64/wheel/./lutris/database
copying build/lib/lutris/database/schema.py -> build/bdist.linux-x86_64/wheel/./lutris/database
copying build/lib/lutris/database/categories.py -> build/bdist.linux-x86_64/wheel/./lutris/database
copying build/lib/lutris/database/sources.py -> build/bdist.linux-x86_64/wheel/./lutris/database
copying build/lib/lutris/sysoptions.py -> build/bdist.linux-x86_64/wheel/./lutris
creating build/bdist.linux-x86_64/wheel/lutris/runners
copying build/lib/lutris/runners/vita3k.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/o2em.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/linux.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/reicast.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/easyrpg.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/steam.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/scummvm.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/wine.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/flatpak.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/json.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/yuzu.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/osmose.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/rpcs3.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/cemu.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/mednafen.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/openmsx.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/duckstation.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/dolphin.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/mupen64plus.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/fsuae.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
creating build/bdist.linux-x86_64/wheel/lutris/runners/commands
copying build/lib/lutris/runners/commands/wine.py -> build/bdist.linux-x86_64/wheel/./lutris/runners/commands
copying build/lib/lutris/runners/commands/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/runners/commands
copying build/lib/lutris/runners/commands/dosbox.py -> build/bdist.linux-x86_64/wheel/./lutris/runners/commands
copying build/lib/lutris/runners/redream.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/jzintv.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/runner.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/hatari.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/ryujinx.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/dosbox.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/mame.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/web.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/libretro.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/pico8.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/atari800.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/zdoom.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/xemu.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/pcsx2.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/snes9x.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runners/vice.py -> build/bdist.linux-x86_64/wheel/./lutris/runners
copying build/lib/lutris/runtime.py -> build/bdist.linux-x86_64/wheel/./lutris
creating build/bdist.linux-x86_64/wheel/lutris/gui
copying build/lib/lutris/gui/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/gui
creating build/bdist.linux-x86_64/wheel/lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/log.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/cache.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/delegates.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/game_import.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/move_game.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/webconnect_dialog.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/runner_install.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/download.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/issue.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/dialogs/uninstall_dialog.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/dialogs
copying build/lib/lutris/gui/lutriswindow.py -> build/bdist.linux-x86_64/wheel/./lutris/gui
copying build/lib/lutris/gui/addgameswindow.py -> build/bdist.linux-x86_64/wheel/./lutris/gui
creating build/bdist.linux-x86_64/wheel/lutris/gui/installer
copying build/lib/lutris/gui/installer/file_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/installer
copying build/lib/lutris/gui/installer/script_picker.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/installer
copying build/lib/lutris/gui/installer/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/installer
copying build/lib/lutris/gui/installer/files_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/installer
copying build/lib/lutris/gui/installer/widgets.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/installer
copying build/lib/lutris/gui/installer/script_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/installer
creating build/bdist.linux-x86_64/wheel/lutris/gui/config
copying build/lib/lutris/gui/config/base_config_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/runner_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/services_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/accounts_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/boxes.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/sysinfo_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/edit_game_categories.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/preferences_dialog.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/add_game_dialog.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/preferences_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/edit_game.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/runner.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/game_common.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/edit_saved_search.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/storage_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/updates_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/edit_category_games.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/config/runners_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/config
copying build/lib/lutris/gui/installerwindow.py -> build/bdist.linux-x86_64/wheel/./lutris/gui
copying build/lib/lutris/gui/download_queue.py -> build/bdist.linux-x86_64/wheel/./lutris/gui
copying build/lib/lutris/gui/application.py -> build/bdist.linux-x86_64/wheel/./lutris/gui
creating build/bdist.linux-x86_64/wheel/lutris/gui/widgets
copying build/lib/lutris/gui/widgets/contextual_menu.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/status_icon.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/common.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/cellrenderers.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/utils.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/gi_composites.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/download_collection_progress_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/window.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/download_progress_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/notifications.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/navigation_stack.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/game_bar.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/log_text_view.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/searchable_combobox.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/sidebar.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/scaled_image.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
copying build/lib/lutris/gui/widgets/progress_box.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/widgets
creating build/bdist.linux-x86_64/wheel/lutris/gui/views
copying build/lib/lutris/gui/views/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/views
copying build/lib/lutris/gui/views/list.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/views
copying build/lib/lutris/gui/views/media_loader.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/views
copying build/lib/lutris/gui/views/store_item.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/views
copying build/lib/lutris/gui/views/grid.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/views
copying build/lib/lutris/gui/views/store.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/views
copying build/lib/lutris/gui/views/base.py -> build/bdist.linux-x86_64/wheel/./lutris/gui/views
creating build/bdist.linux-x86_64/wheel/lutris/services
copying build/lib/lutris/services/steam.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/service_game.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/scummvm.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/gog.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/__init__.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/service_media.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/amazon.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/humblebundle.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/egs.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/flathub.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/dolphin.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/xdg.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/battlenet.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/ubisoft.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/ea_app.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/itchio.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/mame.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/lutris.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/base.py -> build/bdist.linux-x86_64/wheel/./lutris/services
copying build/lib/lutris/services/steamwindows.py -> build/bdist.linux-x86_64/wheel/./lutris/services
running install_data
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/applications
copying share/applications/net.lutris.Lutris.desktop -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/applications
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/metainfo
copying share/metainfo/net.lutris.Lutris.metainfo.xml -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/metainfo
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/man/man1
copying share/man/man1/lutris.1 -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/man/man1
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/microm8.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/sheepshaver.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/ruffle.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/mgba.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/citra.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/virtualjaguar.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/ags.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/speccy.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/minivmac.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/dgen.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/86box.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/tic80.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/stella.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/desmume.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/supermodel.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/basiliskii.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/melonds.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/rosaliesmupengui.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/pcem.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/colem.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/frotz.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
copying share/lutris/json/ppsspp.json -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/json
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/conf
copying share/lutris/conf/origin-openssl3.cnf -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/conf
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/bin
copying share/lutris/bin/lutris-wrapper -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/bin
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/ui
copying share/lutris/ui/lutris-window.ui -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/ui
copying share/lutris/ui/dialog-lutris-login.ui -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/ui
copying share/lutris/ui/download-queue.ui -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/ui
copying share/lutris/ui/lutris.css -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/ui
copying share/lutris/ui/uninstall-dialog.ui -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/ui
copying share/lutris/ui/log-window.ui -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/ui
copying share/lutris/ui/about-dialog.ui -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/ui
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
copying share/lutris/media/side-light.svg -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
copying share/lutris/media/splash-light.svg -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
copying share/lutris/media/side-dark.svg -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
copying share/lutris/media/splash-dark.svg -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
copying share/lutris/media/logo.svg -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
copying share/lutris/media/default_banner.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
copying share/lutris/media/default_icon.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
copying share/lutris/media/mask.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
copying share/lutris/media/logo.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/lutris/media
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/48x48/apps
copying share/icons/hicolor/48x48/apps/lutris.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/48x48/apps
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/128x128/apps
copying share/icons/hicolor/128x128/apps/lutris.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/128x128/apps
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/16x16/apps
copying share/icons/hicolor/16x16/apps/lutris.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/16x16/apps
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/32x32/apps
copying share/icons/hicolor/32x32/apps/lutris.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/32x32/apps
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/scalable/apps
copying share/icons/hicolor/scalable/apps/lutris.svg -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/scalable/apps
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/24x24/apps
copying share/icons/hicolor/24x24/apps/lutris.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/24x24/apps
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/64x64/apps
copying share/icons/hicolor/64x64/apps/lutris.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/64x64/apps
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/22x22/apps
copying share/icons/hicolor/22x22/apps/lutris.png -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/data/share/icons/hicolor/22x22/apps
running install_egg_info
running egg_info
creating lutris.egg-info
writing lutris.egg-info/PKG-INFO
writing dependency_links to lutris.egg-info/dependency_links.txt
writing requirements to lutris.egg-info/requires.txt
writing top-level names to lutris.egg-info/top_level.txt
writing manifest file 'lutris.egg-info/SOURCES.txt'
reading manifest file 'lutris.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
adding license file 'AUTHORS'
writing manifest file 'lutris.egg-info/SOURCES.txt'
Copying lutris.egg-info to build/bdist.linux-x86_64/wheel/./lutris-0.5.18-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/scripts
copying build/scripts-3.12/lutris -> build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/scripts
changing mode of build/bdist.linux-x86_64/wheel/lutris-0.5.18.data/scripts/lutris to 755
creating build/bdist.linux-x86_64/wheel/lutris-0.5.18.dist-info/WHEEL
creating 'dist/lutris-0.5.18-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'lutris/__init__.py'
adding 'lutris/api.py'
adding 'lutris/cache.py'
adding 'lutris/config.py'
adding 'lutris/exception_backstops.py'
adding 'lutris/exceptions.py'
adding 'lutris/game.py'
adding 'lutris/game_actions.py'
adding 'lutris/monitored_command.py'
adding 'lutris/runner_interpreter.py'
adding 'lutris/runtime.py'
adding 'lutris/search.py'
adding 'lutris/search_predicate.py'
adding 'lutris/settings.py'
adding 'lutris/startup.py'
adding 'lutris/style_manager.py'
adding 'lutris/sysoptions.py'
adding 'lutris/database/__init__.py'
adding 'lutris/database/categories.py'
adding 'lutris/database/games.py'
adding 'lutris/database/saved_searches.py'
adding 'lutris/database/schema.py'
adding 'lutris/database/services.py'
adding 'lutris/database/sources.py'
adding 'lutris/database/sql.py'
adding 'lutris/gui/__init__.py'
adding 'lutris/gui/addgameswindow.py'
adding 'lutris/gui/application.py'
adding 'lutris/gui/download_queue.py'
adding 'lutris/gui/installerwindow.py'
adding 'lutris/gui/lutriswindow.py'
adding 'lutris/gui/config/__init__.py'
adding 'lutris/gui/config/accounts_box.py'
adding 'lutris/gui/config/add_game_dialog.py'
adding 'lutris/gui/config/base_config_box.py'
adding 'lutris/gui/config/boxes.py'
adding 'lutris/gui/config/edit_category_games.py'
adding 'lutris/gui/config/edit_game.py'
adding 'lutris/gui/config/edit_game_categories.py'
adding 'lutris/gui/config/edit_saved_search.py'
adding 'lutris/gui/config/game_common.py'
adding 'lutris/gui/config/preferences_box.py'
adding 'lutris/gui/config/preferences_dialog.py'
adding 'lutris/gui/config/runner.py'
adding 'lutris/gui/config/runner_box.py'
adding 'lutris/gui/config/runners_box.py'
adding 'lutris/gui/config/services_box.py'
adding 'lutris/gui/config/storage_box.py'
adding 'lutris/gui/config/sysinfo_box.py'
adding 'lutris/gui/config/updates_box.py'
adding 'lutris/gui/dialogs/__init__.py'
adding 'lutris/gui/dialogs/cache.py'
adding 'lutris/gui/dialogs/delegates.py'
adding 'lutris/gui/dialogs/download.py'
adding 'lutris/gui/dialogs/game_import.py'
adding 'lutris/gui/dialogs/issue.py'
adding 'lutris/gui/dialogs/log.py'
adding 'lutris/gui/dialogs/move_game.py'
adding 'lutris/gui/dialogs/runner_install.py'
adding 'lutris/gui/dialogs/uninstall_dialog.py'
adding 'lutris/gui/dialogs/webconnect_dialog.py'
adding 'lutris/gui/installer/__init__.py'
adding 'lutris/gui/installer/file_box.py'
adding 'lutris/gui/installer/files_box.py'
adding 'lutris/gui/installer/script_box.py'
adding 'lutris/gui/installer/script_picker.py'
adding 'lutris/gui/installer/widgets.py'
adding 'lutris/gui/views/__init__.py'
adding 'lutris/gui/views/base.py'
adding 'lutris/gui/views/grid.py'
adding 'lutris/gui/views/list.py'
adding 'lutris/gui/views/media_loader.py'
adding 'lutris/gui/views/store.py'
adding 'lutris/gui/views/store_item.py'
adding 'lutris/gui/widgets/__init__.py'
adding 'lutris/gui/widgets/cellrenderers.py'
adding 'lutris/gui/widgets/common.py'
adding 'lutris/gui/widgets/contextual_menu.py'
adding 'lutris/gui/widgets/download_collection_progress_box.py'
adding 'lutris/gui/widgets/download_progress_box.py'
adding 'lutris/gui/widgets/game_bar.py'
adding 'lutris/gui/widgets/gi_composites.py'
adding 'lutris/gui/widgets/log_text_view.py'
adding 'lutris/gui/widgets/navigation_stack.py'
adding 'lutris/gui/widgets/notifications.py'
adding 'lutris/gui/widgets/progress_box.py'
adding 'lutris/gui/widgets/scaled_image.py'
adding 'lutris/gui/widgets/searchable_combobox.py'
adding 'lutris/gui/widgets/sidebar.py'
adding 'lutris/gui/widgets/status_icon.py'
adding 'lutris/gui/widgets/utils.py'
adding 'lutris/gui/widgets/window.py'
adding 'lutris/installer/__init__.py'
adding 'lutris/installer/commands.py'
adding 'lutris/installer/errors.py'
adding 'lutris/installer/installer.py'
adding 'lutris/installer/installer_file.py'
adding 'lutris/installer/installer_file_collection.py'
adding 'lutris/installer/interpreter.py'
adding 'lutris/installer/steam_installer.py'
adding 'lutris/migrations/__init__.py'
adding 'lutris/migrations/mess_to_mame.py'
adding 'lutris/migrations/migrate_banners.py'
adding 'lutris/migrations/migrate_hidden_category.py'
adding 'lutris/migrations/migrate_hidden_ids.py'
adding 'lutris/migrations/migrate_sortname.py'
adding 'lutris/migrations/migrate_steam_appids.py'
adding 'lutris/migrations/retrieve_discord_appids.py'
adding 'lutris/runners/__init__.py'
adding 'lutris/runners/atari800.py'
adding 'lutris/runners/cemu.py'
adding 'lutris/runners/dolphin.py'
adding 'lutris/runners/dosbox.py'
adding 'lutris/runners/duckstation.py'
adding 'lutris/runners/easyrpg.py'
adding 'lutris/runners/flatpak.py'
adding 'lutris/runners/fsuae.py'
adding 'lutris/runners/hatari.py'
adding 'lutris/runners/json.py'
adding 'lutris/runners/jzintv.py'
adding 'lutris/runners/libretro.py'
adding 'lutris/runners/linux.py'
adding 'lutris/runners/mame.py'
adding 'lutris/runners/mednafen.py'
adding 'lutris/runners/mupen64plus.py'
adding 'lutris/runners/o2em.py'
adding 'lutris/runners/openmsx.py'
adding 'lutris/runners/osmose.py'
adding 'lutris/runners/pcsx2.py'
adding 'lutris/runners/pico8.py'
adding 'lutris/runners/redream.py'
adding 'lutris/runners/reicast.py'
adding 'lutris/runners/rpcs3.py'
adding 'lutris/runners/runner.py'
adding 'lutris/runners/ryujinx.py'
adding 'lutris/runners/scummvm.py'
adding 'lutris/runners/snes9x.py'
adding 'lutris/runners/steam.py'
adding 'lutris/runners/vice.py'
adding 'lutris/runners/vita3k.py'
adding 'lutris/runners/web.py'
adding 'lutris/runners/wine.py'
adding 'lutris/runners/xemu.py'
adding 'lutris/runners/yuzu.py'
adding 'lutris/runners/zdoom.py'
adding 'lutris/runners/commands/__init__.py'
adding 'lutris/runners/commands/dosbox.py'
adding 'lutris/runners/commands/wine.py'
adding 'lutris/scanners/__init__.py'
adding 'lutris/scanners/default_installers.py'
adding 'lutris/scanners/lutris.py'
adding 'lutris/scanners/retroarch.py'
adding 'lutris/scanners/tosec.py'
adding 'lutris/services/__init__.py'
adding 'lutris/services/amazon.py'
adding 'lutris/services/base.py'
adding 'lutris/services/battlenet.py'
adding 'lutris/services/dolphin.py'
adding 'lutris/services/ea_app.py'
adding 'lutris/services/egs.py'
adding 'lutris/services/flathub.py'
adding 'lutris/services/gog.py'
adding 'lutris/services/humblebundle.py'
adding 'lutris/services/itchio.py'
adding 'lutris/services/lutris.py'
adding 'lutris/services/mame.py'
adding 'lutris/services/scummvm.py'
adding 'lutris/services/service_game.py'
adding 'lutris/services/service_media.py'
adding 'lutris/services/steam.py'
adding 'lutris/services/steamwindows.py'
adding 'lutris/services/ubisoft.py'
adding 'lutris/services/xdg.py'
adding 'lutris/util/__init__.py'
adding 'lutris/util/busy.py'
adding 'lutris/util/cookies.py'
adding 'lutris/util/datapath.py'
adding 'lutris/util/display.py'
adding 'lutris/util/dolphin.py'
adding 'lutris/util/downloader.py'
adding 'lutris/util/extract.py'
adding 'lutris/util/fileio.py'
adding 'lutris/util/flatpak.py'
adding 'lutris/util/game_finder.py'
adding 'lutris/util/gamecontrollerdb.py'
adding 'lutris/util/gog.py'
adding 'lutris/util/http.py'
adding 'lutris/util/i18n.py'
adding 'lutris/util/jobs.py'
adding 'lutris/util/joypad.py'
adding 'lutris/util/library_sync.py'
adding 'lutris/util/libretro.py'
adding 'lutris/util/linux.py'
adding 'lutris/util/log.py'
adding 'lutris/util/magic.py'
adding 'lutris/util/moddb.py'
adding 'lutris/util/nvidia.py'
adding 'lutris/util/path_cache.py'
adding 'lutris/util/portals.py'
adding 'lutris/util/process.py'
adding 'lutris/util/process_watcher.py'
adding 'lutris/util/resources.py'
adding 'lutris/util/savesync.py'
adding 'lutris/util/settings.py'
adding 'lutris/util/shell.py'
adding 'lutris/util/strings.py'
adding 'lutris/util/system.py'
adding 'lutris/util/test_config.py'
adding 'lutris/util/timer.py'
adding 'lutris/util/tokenization.py'
adding 'lutris/util/urlhandler.py'
adding 'lutris/util/xdgshortcuts.py'
adding 'lutris/util/yaml.py'
adding 'lutris/util/amazon/__init__.py'
adding 'lutris/util/amazon/protobuf_decoder.py'
adding 'lutris/util/amazon/sds_proto2.py'
adding 'lutris/util/battlenet/__init__.py'
adding 'lutris/util/battlenet/definitions.py'
adding 'lutris/util/battlenet/product_db_pb2.py'
adding 'lutris/util/discord/__init__.py'
adding 'lutris/util/discord/base.py'
adding 'lutris/util/discord/client.py'
adding 'lutris/util/discord/rpc.py'
adding 'lutris/util/dolphin/__init__.py'
adding 'lutris/util/dolphin/cache_reader.py'
adding 'lutris/util/egs/__init__.py'
adding 'lutris/util/egs/egs_launcher.py'
adding 'lutris/util/graphics/__init__.py'
adding 'lutris/util/graphics/displayconfig.py'
adding 'lutris/util/graphics/drivers.py'
adding 'lutris/util/graphics/glxinfo.py'
adding 'lutris/util/graphics/gpu.py'
adding 'lutris/util/graphics/vkquery.py'
adding 'lutris/util/graphics/xephyr.py'
adding 'lutris/util/graphics/xrandr.py'
adding 'lutris/util/mame/__init__.py'
adding 'lutris/util/mame/database.py'
adding 'lutris/util/mame/ini.py'
adding 'lutris/util/retroarch/core_config.py'
adding 'lutris/util/steam/__init__.py'
adding 'lutris/util/steam/appmanifest.py'
adding 'lutris/util/steam/config.py'
adding 'lutris/util/steam/log.py'
adding 'lutris/util/steam/shortcut.py'
adding 'lutris/util/steam/steamid.py'
adding 'lutris/util/steam/vdfutils.py'
adding 'lutris/util/steam/watcher.py'
adding 'lutris/util/steam/vdf/__init__.py'
adding 'lutris/util/steam/vdf/vdict.py'
adding 'lutris/util/ubisoft/client.py'
adding 'lutris/util/ubisoft/consts.py'
adding 'lutris/util/ubisoft/helpers.py'
adding 'lutris/util/ubisoft/parser.py'
adding 'lutris/util/wine/__init__.py'
adding 'lutris/util/wine/cabinstall.py'
adding 'lutris/util/wine/d3d_extras.py'
adding 'lutris/util/wine/dgvoodoo2.py'
adding 'lutris/util/wine/dll_manager.py'
adding 'lutris/util/wine/dxvk.py'
adding 'lutris/util/wine/dxvk_nvapi.py'
adding 'lutris/util/wine/extract_icon.py'
adding 'lutris/util/wine/fsync.py'
adding 'lutris/util/wine/prefix.py'
adding 'lutris/util/wine/proton.py'
adding 'lutris/util/wine/registry.py'
adding 'lutris/util/wine/vkd3d.py'
adding 'lutris/util/wine/wine.py'
adding 'lutris-0.5.18.data/data/share/applications/net.lutris.Lutris.desktop'
adding 'lutris-0.5.18.data/data/share/icons/hicolor/128x128/apps/lutris.png'
adding 'lutris-0.5.18.data/data/share/icons/hicolor/16x16/apps/lutris.png'
adding 'lutris-0.5.18.data/data/share/icons/hicolor/22x22/apps/lutris.png'
adding 'lutris-0.5.18.data/data/share/icons/hicolor/24x24/apps/lutris.png'
adding 'lutris-0.5.18.data/data/share/icons/hicolor/32x32/apps/lutris.png'
adding 'lutris-0.5.18.data/data/share/icons/hicolor/48x48/apps/lutris.png'
adding 'lutris-0.5.18.data/data/share/icons/hicolor/64x64/apps/lutris.png'
adding 'lutris-0.5.18.data/data/share/icons/hicolor/scalable/apps/lutris.svg'
adding 'lutris-0.5.18.data/data/share/lutris/bin/lutris-wrapper'
adding 'lutris-0.5.18.data/data/share/lutris/conf/origin-openssl3.cnf'
adding 'lutris-0.5.18.data/data/share/lutris/json/86box.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/ags.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/basiliskii.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/citra.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/colem.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/desmume.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/dgen.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/frotz.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/melonds.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/mgba.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/microm8.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/minivmac.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/pcem.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/ppsspp.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/rosaliesmupengui.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/ruffle.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/sheepshaver.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/speccy.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/stella.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/supermodel.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/tic80.json'
adding 'lutris-0.5.18.data/data/share/lutris/json/virtualjaguar.json'
adding 'lutris-0.5.18.data/data/share/lutris/media/default_banner.png'
adding 'lutris-0.5.18.data/data/share/lutris/media/default_icon.png'
adding 'lutris-0.5.18.data/data/share/lutris/media/logo.png'
adding 'lutris-0.5.18.data/data/share/lutris/media/logo.svg'
adding 'lutris-0.5.18.data/data/share/lutris/media/mask.png'
adding 'lutris-0.5.18.data/data/share/lutris/media/side-dark.svg'
adding 'lutris-0.5.18.data/data/share/lutris/media/side-light.svg'
adding 'lutris-0.5.18.data/data/share/lutris/media/splash-dark.svg'
adding 'lutris-0.5.18.data/data/share/lutris/media/splash-light.svg'
adding 'lutris-0.5.18.data/data/share/lutris/ui/about-dialog.ui'
adding 'lutris-0.5.18.data/data/share/lutris/ui/dialog-lutris-login.ui'
adding 'lutris-0.5.18.data/data/share/lutris/ui/download-queue.ui'
adding 'lutris-0.5.18.data/data/share/lutris/ui/log-window.ui'
adding 'lutris-0.5.18.data/data/share/lutris/ui/lutris-window.ui'
adding 'lutris-0.5.18.data/data/share/lutris/ui/lutris.css'
adding 'lutris-0.5.18.data/data/share/lutris/ui/uninstall-dialog.ui'
adding 'lutris-0.5.18.data/data/share/man/man1/lutris.1'
adding 'lutris-0.5.18.data/data/share/metainfo/net.lutris.Lutris.metainfo.xml'
adding 'lutris-0.5.18.data/scripts/lutris'
adding 'lutris-0.5.18.dist-info/AUTHORS'
adding 'lutris-0.5.18.dist-info/LICENSE'
adding 'lutris-0.5.18.dist-info/METADATA'
adding 'lutris-0.5.18.dist-info/WHEEL'
adding 'lutris-0.5.18.dist-info/top_level.txt'
adding 'lutris-0.5.18.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed lutris-0.5.18-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: giDiscoverSelf
@nix { "action": "setPhase", "phase": "giDiscoverSelf" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: giDiscoverSelf
@nix { "action": "setPhase", "phase": "giDiscoverSelf" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: giDiscoverSelf
@nix { "action": "setPhase", "phase": "giDiscoverSelf" }
Running phase: giDiscoverSelf
@nix { "action": "setPhase", "phase": "giDiscoverSelf" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: gappsWrapperArgsHook
@nix { "action": "setPhase", "phase": "gappsWrapperArgsHook" }
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: dropIconThemeCache
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/38cqr0caajmn1zcqrmkmm59bfri5kcnz-lutris-unwrapped-0.5.18
checking for references to /build/ in /nix/store/38cqr0caajmn1zcqrmkmm59bfri5kcnz-lutris-unwrapped-0.5.18...
gzipping man pages under /nix/store/38cqr0caajmn1zcqrmkmm59bfri5kcnz-lutris-unwrapped-0.5.18/share/man/
patching script interpreter paths in /nix/store/38cqr0caajmn1zcqrmkmm59bfri5kcnz-lutris-unwrapped-0.5.18
/nix/store/38cqr0caajmn1zcqrmkmm59bfri5kcnz-lutris-unwrapped-0.5.18/share/lutris/bin/lutris-wrapper: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3"
stripping (with command strip and flags -S -p) in  /nix/store/38cqr0caajmn1zcqrmkmm59bfri5kcnz-lutris-unwrapped-0.5.18/lib /nix/store/38cqr0caajmn1zcqrmkmm59bfri5kcnz-lutris-unwrapped-0.5.18/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/g615h0k2kmb1zl21j1y9v7lm2j4cgzpv-lutris-unwrapped-0.5.18-dist
checking for references to /build/ in /nix/store/g615h0k2kmb1zl21j1y9v7lm2j4cgzpv-lutris-unwrapped-0.5.18-dist...
patching script interpreter paths in /nix/store/g615h0k2kmb1zl21j1y9v7lm2j4cgzpv-lutris-unwrapped-0.5.18-dist
Rewriting #!/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12 to #!/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7
wrapping `/nix/store/38cqr0caajmn1zcqrmkmm59bfri5kcnz-lutris-unwrapped-0.5.18/bin/lutris'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
rm tests/fixtures/pga.db -f
nose2
/build/source/lutris/startup.py:12: PyGIWarning: GdkPixbuf was imported without specifying a version first. Use gi.require_version('GdkPixbuf', '2.0') before import to ensure that the right version gets loaded.
  from gi.repository import GdkPixbuf
2024-12-06 02:09:35,888: Command 'wine' not found on your system
WARNING:lutris.util.log:Command 'wine' not found on your system
/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig: Can't open cache file /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/etc/ld.so.cache
: No such file or directory
2024-12-06 02:09:35,926: ['/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig', '-p'] command failed: Command '['/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig', '-p']' returned non-zero exit status 1.
ERROR:lutris.util.log:['/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig', '-p'] command failed: Command '['/nix/store/zw5haplzbwjgbp3yykhm6iprkpfppzxb-glibc-2.40-36-bin/bin/ldconfig', '-p']' returned non-zero exit status 1.
2024-12-06 02:09:35,927: No GPU available on this system!
ERROR:lutris.util.log:No GPU available on this system!
Error: couldn't find RGB GLX visual or fbconfig
2024-12-06 02:09:35,933: Invalid glxinfo received
WARNING:lutris.util.log:Invalid glxinfo received
2024-12-06 02:09:36,005: Couldn't find a terminal emulator.
ERROR:lutris.util.log:Couldn't find a terminal emulator.
2024-12-06 02:09:37,511: The Battle.net source is unavailable because Google protobuf could not be loaded: Descriptors cannot be created directly.
If this call came from a _pb2.py file, your generated code is out of date and must be regenerated with protoc >= 3.19.0.
If you cannot immediately regenerate your protos, some other possible workarounds are:
 1. Downgrade the protobuf package to 3.20.x or lower.
 2. Set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python (but this will use pure-Python parsing and will be much slower).

More information: https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates
WARNING:lutris.util.log:The Battle.net source is unavailable because Google protobuf could not be loaded: Descriptors cannot be created directly.
If this call came from a _pb2.py file, your generated code is out of date and must be regenerated with protoc >= 3.19.0.
If you cannot immediately regenerate your protos, some other possible workarounds are:
 1. Downgrade the protobuf package to 3.20.x or lower.
 2. Set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION=python (but this will use pure-Python parsing and will be much slower).

More information: https://developers.google.com/protocol-buffers/docs/news/2022-05-06#python-updates
.....................2024-12-06 02:09:38,305: Invalid playtime value '-'
WARNING:lutris.util.log:Invalid playtime value '-'
.............Exception ignored in: <_io.TextIOWrapper name='<stdout>' mode='w' encoding='utf-8'>
BrokenPipeError: [Errno 32] Broken pipe
.E2024-12-06 02:10:10,076: The command "substitute" does not exist.
ERROR:lutris.util.log:The command "substitute" does not exist.
..2024-12-06 02:10:10,084: This installer doesn't have a 'script' section
ERROR:lutris.util.log:This installer doesn't have a 'script' section
.............................2024-12-06 02:10:10,507: The moddb library is not available, though the installer is attempting to install a file hosted on moddb.com. The moddb.com URLs will not be transformed, and rather passed as-is.
WARNING:lutris.util.log:The moddb library is not available, though the installer is attempting to install a file hosted on moddb.com. The moddb.com URLs will not be transformed, and rather passed as-is.
..................2024-12-06 02:10:10,587: Unable to generate a default for 'version': No versions of Wine are installed.
Traceback (most recent call last):
  File "/build/source/lutris/config.py", line 240, in get_defaults
    default = default()
              ^^^^^^^^^
  File "/build/source/lutris/util/wine/wine.py", line 203, in get_default_wine_version
    raise UnavailableRunnerError(_("No versions of Wine are installed."))
lutris.exceptions.UnavailableRunnerError: No versions of Wine are installed.
ERROR:lutris.util.log:Unable to generate a default for 'version': No versions of Wine are installed.
Traceback (most recent call last):
  File "/build/source/lutris/config.py", line 240, in get_defaults
    default = default()
              ^^^^^^^^^
  File "/build/source/lutris/util/wine/wine.py", line 203, in get_default_wine_version
    raise UnavailableRunnerError(_("No versions of Wine are installed."))
lutris.exceptions.UnavailableRunnerError: No versions of Wine are installed.
.2024-12-06 02:10:10,660: Unable to generate a default for 'version': No versions of Wine are installed.
Traceback (most recent call last):
  File "/build/source/lutris/config.py", line 240, in get_defaults
    default = default()
              ^^^^^^^^^
  File "/build/source/lutris/util/wine/wine.py", line 203, in get_default_wine_version
    raise UnavailableRunnerError(_("No versions of Wine are installed."))
lutris.exceptions.UnavailableRunnerError: No versions of Wine are installed.
ERROR:lutris.util.log:Unable to generate a default for 'version': No versions of Wine are installed.
Traceback (most recent call last):
  File "/build/source/lutris/config.py", line 240, in get_defaults
    default = default()
              ^^^^^^^^^
  File "/build/source/lutris/util/wine/wine.py", line 203, in get_default_wine_version
    raise UnavailableRunnerError(_("No versions of Wine are installed."))
lutris.exceptions.UnavailableRunnerError: No versions of Wine are installed.
...2024-12-06 02:10:10,872: Unable to generate a default for 'version': No versions of Wine are installed.
Traceback (most recent call last):
  File "/build/source/lutris/config.py", line 240, in get_defaults
    default = default()
              ^^^^^^^^^
  File "/build/source/lutris/util/wine/wine.py", line 203, in get_default_wine_version
    raise UnavailableRunnerError(_("No versions of Wine are installed."))
lutris.exceptions.UnavailableRunnerError: No versions of Wine are installed.
ERROR:lutris.util.log:Unable to generate a default for 'version': No versions of Wine are installed.
Traceback (most recent call last):
  File "/build/source/lutris/config.py", line 240, in get_defaults
    default = default()
              ^^^^^^^^^
  File "/build/source/lutris/util/wine/wine.py", line 203, in get_default_wine_version
    raise UnavailableRunnerError(_("No versions of Wine are installed."))
lutris.exceptions.UnavailableRunnerError: No versions of Wine are installed.
..2024-12-06 02:10:11,001: Unable to generate a default for 'version': No versions of Wine are installed.
Traceback (most recent call last):
  File "/build/source/lutris/config.py", line 240, in get_defaults
    default = default()
              ^^^^^^^^^
  File "/build/source/lutris/util/wine/wine.py", line 203, in get_default_wine_version
    raise UnavailableRunnerError(_("No versions of Wine are installed."))
lutris.exceptions.UnavailableRunnerError: No versions of Wine are installed.
ERROR:lutris.util.log:Unable to generate a default for 'version': No versions of Wine are installed.
Traceback (most recent call last):
  File "/build/source/lutris/config.py", line 240, in get_defaults
    default = default()
              ^^^^^^^^^
  File "/build/source/lutris/util/wine/wine.py", line 203, in get_default_wine_version
    raise UnavailableRunnerError(_("No versions of Wine are installed."))
lutris.exceptions.UnavailableRunnerError: No versions of Wine are installed.
........2024-12-06 02:10:11,382: Migrating basetable field new_field
INFO:lutris.util.log:Migrating basetable field new_field
..........
======================================================================
ERROR: test_excluded_initial_process (test_lutris_wrapper.LutrisWrapperTestCase.test_excluded_initial_process)
Test that an excluded process that starts a monitored process works
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/tests/test_lutris_wrapper.py", line 57, in test_excluded_initial_process
    wrapper_proc.wait(30)
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 1264, in wait
    return self._wait(timeout=timeout)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/subprocess.py", line 2045, in _wait
    raise TimeoutExpired(self.args, timeout)
subprocess.TimeoutExpired: Command '['/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/bin/python3.12', 'share/lutris/bin/lutris-wrapper', 'title', '0', '1', 'bash', 'bash', '-c', 'echo Hello World; exec 1>&-; while sleep infinity; do true; done']' timed out after 30 seconds

----------------------------------------------------------------------
Ran 109 tests in 33.779s

FAILED (errors=1)
make: *** [Makefile:60: test] Error 1
```
