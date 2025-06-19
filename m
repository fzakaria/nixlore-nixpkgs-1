From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypresence: 4.3.0 -> 4.3.0-unstable-2025-03-27
Date: Thu, 19 Jun 2025 06:12:48 +0000
Message-ID: <405117.c2986760622@nixpkgs.nixlore.dev>
In-Reply-To: <405117@nixpkgs.nixlore.dev>
References: <405117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405117#issuecomment-2986760622
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405117`
Commit: `193079bef506a285458cb7b6324e5d06c1b63923`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc

  :white_check_mark: 13 packages built:

- lutris
- lutris-free
- lutris-unwrapped
- python312Packages.pypresence
- python312Packages.pypresence.dist
- python313Packages.pypresence
- python313Packages.pypresence.dist
- rare
- rare.dist
- skytemple
- skytemple.dist
- tauon
- tauon.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- quodlibet-full
- quodlibet-full.dist
- quodlibet-full.doc
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc

  :white_check_mark: 10 packages built:

- python312Packages.pypresence
- python312Packages.pypresence.dist
- python313Packages.pypresence
- python313Packages.pypresence.dist
- rare
- rare.dist
- skytemple
- skytemple.dist
- tauon
- tauon.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.pypresence
- python312Packages.pypresence.dist
- python313Packages.pypresence
- python313Packages.pypresence.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.pypresence
- python312Packages.pypresence.dist
- python313Packages.pypresence
- python313Packages.pypresence.dist

---

Error logs: `x86_64-linux`

quodlibet-full
<pre>        D: [0000.000] util.i18n.init: LANGUAGE: None
        D: [0000.000] util.i18n.init: LANG: 'C.UTF-8'
        D: [0000.000] util.i18n.init: LANGUAGE: 'C'
        D: [0000.000] _init._init_gettext: Using local locale dir /build/source/build/share/locale
        D: [0000.000] util.i18n.register_translation: No translation found for domain 'quodlibet' in '/build/source/build/share/locale'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/formats/__pycache__'
        D: [0000.000] formats._misc.init: MimeType=application/x-flac;audio/aac;audio/aiff;audio/dsf;audio/midi;audio/mp3;audio/mp4;audio/mpeg;audio/mpeg4;audio/mpg;audio/ogg;audio/vorbis;audio/wav;audio/wave;audio/x-aac;audio/x-aiff;audio/x-flac;audio/x-m4a;audio/x-midi;audio/x-mp3;audio/x-mpc;audio/x-mpeg;audio/x-ms-wma;audio/x-ms-wmv;audio/x-musepack;audio/x-oggflac;audio/x-speex;audio/x-tta;audio/x-wav;audio/x-wavpack;audio/x-wma;video/ogg;video/x-ms-asf;video/x-theora;video/x-wmv;
        D: [0000.000] formats._misc.init: Supported formats: aac, aiff, dsf, midi, monkeysaudio, mp3, mp4, mpc, spc, trueaudio, vgm, wav, wavpack, wma, xiph
        D: [0000.000] ModuleScanner.rescan: Rescanning..
        D: [0000.000] ModuleScanner.rescan: Rescanning done: 98 added, 0 removed, 4 error(s)
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/playlists/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/collection/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/albums/__pycache__'
        D: [0000.000] Playlist.__init__: Playlist 'foo' initialised without library
=========================== short test summary info ============================
ERROR tests/plugin/test_prefs.py - quodlibet.plugins.MissingModulePluginError: Couldn't find module 'telnetlib...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 5 deselected, 4 warnings, 1 error in 4.39s ==================
Failed to launch bus: Failed to spawn child process ?/run/current-system/sw/bin/dbus-daemon? (No such file or directory)</pre>

quodlibet-xine-full
<pre>        D: [0000.000] util.i18n.init: LANGUAGE: None
        D: [0000.000] util.i18n.init: LANG: 'C.UTF-8'
        D: [0000.000] util.i18n.init: LANGUAGE: 'C'
        D: [0000.000] _init._init_gettext: Using local locale dir /build/source/build/share/locale
        D: [0000.000] util.i18n.register_translation: No translation found for domain 'quodlibet' in '/build/source/build/share/locale'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/formats/__pycache__'
        D: [0000.000] formats._misc.init: MimeType=application/x-flac;audio/aac;audio/aiff;audio/dsf;audio/midi;audio/mp3;audio/mp4;audio/mpeg;audio/mpeg4;audio/mpg;audio/ogg;audio/vorbis;audio/wav;audio/wave;audio/x-aac;audio/x-aiff;audio/x-flac;audio/x-m4a;audio/x-midi;audio/x-mp3;audio/x-mpc;audio/x-mpeg;audio/x-ms-wma;audio/x-ms-wmv;audio/x-musepack;audio/x-oggflac;audio/x-speex;audio/x-tta;audio/x-wav;audio/x-wavpack;audio/x-wma;video/ogg;video/x-ms-asf;video/x-theora;video/x-wmv;
        D: [0000.000] formats._misc.init: Supported formats: aac, aiff, dsf, midi, monkeysaudio, mp3, mp4, mpc, spc, trueaudio, vgm, wav, wavpack, wma, xiph
        D: [0000.000] ModuleScanner.rescan: Rescanning..
        D: [0000.000] ModuleScanner.rescan: Rescanning done: 92 added, 0 removed, 10 error(s)
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/collection/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/playlists/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/albums/__pycache__'
        D: [0000.000] Playlist.__init__: Playlist 'foo' initialised without library
=========================== short test summary info ============================
ERROR tests/plugin/test_prefs.py - quodlibet.plugins.MissingModulePluginError: Couldn't find module 'telnetlib...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 5 deselected, 4 warnings, 1 error in 5.17s ==================
Failed to launch bus: Failed to spawn child process ?/run/current-system/sw/bin/dbus-daemon? (No such file or directory)</pre>

---

Error logs: `aarch64-linux`

quodlibet-full
<pre>        D: [0000.000] util.i18n.init: LANGUAGE: None
        D: [0000.000] util.i18n.init: LANG: 'C.UTF-8'
        D: [0000.000] util.i18n.init: LANGUAGE: 'C'
        D: [0000.000] _init._init_gettext: Using local locale dir /build/source/build/share/locale
        D: [0000.000] util.i18n.register_translation: No translation found for domain 'quodlibet' in '/build/source/build/share/locale'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/formats/__pycache__'
        D: [0000.000] formats._misc.init: MimeType=application/x-flac;audio/aac;audio/aiff;audio/dsf;audio/midi;audio/mp3;audio/mp4;audio/mpeg;audio/mpeg4;audio/mpg;audio/ogg;audio/vorbis;audio/wav;audio/wave;audio/x-aac;audio/x-aiff;audio/x-flac;audio/x-m4a;audio/x-midi;audio/x-mp3;audio/x-mpc;audio/x-mpeg;audio/x-ms-wma;audio/x-ms-wmv;audio/x-musepack;audio/x-oggflac;audio/x-speex;audio/x-tta;audio/x-wav;audio/x-wavpack;audio/x-wma;video/ogg;video/x-ms-asf;video/x-theora;video/x-wmv;
        D: [0000.000] formats._misc.init: Supported formats: aac, aiff, dsf, midi, monkeysaudio, mp3, mp4, mpc, spc, trueaudio, vgm, wav, wavpack, wma, xiph
        D: [0000.000] ModuleScanner.rescan: Rescanning..
        D: [0000.000] ModuleScanner.rescan: Rescanning done: 98 added, 0 removed, 4 error(s)
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/collection/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/playlists/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/albums/__pycache__'
        D: [0000.000] Playlist.__init__: Playlist 'foo' initialised without library
=========================== short test summary info ============================
ERROR tests/plugin/test_prefs.py - quodlibet.plugins.MissingModulePluginError: Couldn't find module 'telnetlib...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 5 deselected, 4 warnings, 1 error in 5.11s ==================
Failed to launch bus: Failed to spawn child process ?/run/current-system/sw/bin/dbus-daemon? (No such file or directory)</pre>

quodlibet-xine-full
<pre>        D: [0000.000] util.i18n.init: LANGUAGE: None
        D: [0000.000] util.i18n.init: LANG: 'C.UTF-8'
        D: [0000.000] util.i18n.init: LANGUAGE: 'C'
        D: [0000.000] _init._init_gettext: Using local locale dir /build/source/build/share/locale
        D: [0000.000] util.i18n.register_translation: No translation found for domain 'quodlibet' in '/build/source/build/share/locale'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/formats/__pycache__'
        D: [0000.000] formats._misc.init: MimeType=application/x-flac;audio/aac;audio/aiff;audio/dsf;audio/midi;audio/mp3;audio/mp4;audio/mpeg;audio/mpeg4;audio/mpg;audio/ogg;audio/vorbis;audio/wav;audio/wave;audio/x-aac;audio/x-aiff;audio/x-flac;audio/x-m4a;audio/x-midi;audio/x-mp3;audio/x-mpc;audio/x-mpeg;audio/x-ms-wma;audio/x-ms-wmv;audio/x-musepack;audio/x-oggflac;audio/x-speex;audio/x-tta;audio/x-wav;audio/x-wavpack;audio/x-wma;video/ogg;video/x-ms-asf;video/x-theora;video/x-wmv;
        D: [0000.000] formats._misc.init: Supported formats: aac, aiff, dsf, midi, monkeysaudio, mp3, mp4, mpc, spc, trueaudio, vgm, wav, wavpack, wma, xiph
        D: [0000.000] ModuleScanner.rescan: Rescanning..
        D: [0000.000] ModuleScanner.rescan: Rescanning done: 92 added, 0 removed, 10 error(s)
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/playlists/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/albums/__pycache__'
        D: [0000.000] util.importhelper.get_importables: Ignoring '/build/source/quodlibet/browsers/collection/__pycache__'
        D: [0000.000] Playlist.__init__: Playlist 'foo' initialised without library
=========================== short test summary info ============================
ERROR tests/plugin/test_prefs.py - quodlibet.plugins.MissingModulePluginError: Couldn't find module 'telnetlib...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================== 5 deselected, 4 warnings, 1 error in 4.06s ==================
Failed to launch bus: Failed to spawn child process ?/run/current-system/sw/bin/dbus-daemon? (No such file or directory)</pre>
