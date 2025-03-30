From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: remove llvm build
Date: Sun, 30 Mar 2025 13:19:51 +0000
Message-ID: <391966.c2764561062@nixpkgs.nixlore.dev>
In-Reply-To: <391966@nixpkgs.nixlore.dev>
References: <391966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391966#issuecomment-2764561062
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 391966`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- eddie
- eventstore
- msbuild
- networkminer
- roslyn
- spotlight-downloader

  :x: 1 package failed to build:

- snapdragon-profiler

  :white_check_mark: 109 packages built:

- appindicator-sharp
- avrdudess
- bicep
- ckan
- convchain
- dbus-sharp-1_0
- dbus-sharp-2_0
- dbus-sharp-glib-1_0
- dbus-sharp-glib-2_0
- diffoscope
- diffoscope.dist
- diffoscope.man
- dotnetPackages.FuzzyLogicLibrary
- dotnetPackages.MaxMindDb
- dotnetPackages.MaxMindGeoIP2
- dotnetPackages.MonoAddins
- dotnetPackages.MonoNat
- dotnetPackages.NUnit (dotnetPackages.NUnit2)
- dotnetPackages.NUnit3
- dotnetPackages.NUnitConsole
- dotnetPackages.NUnitRunners
- dotnetPackages.NewtonsoftJson
- nuget (dotnetPackages.Nuget)
- dotnetPackages.OpenNAT
- dotnetPackages.Paket
- dotnetPackages.RestSharp
- dotnetPackages.SharpFont
- dotnetPackages.SharpZipLib
- dotnetPackages.SmartIrc4net
- dotnetPackages.StyleCopMSBuild
- dotnetPackages.StyleCopPlusMSBuild
- dotnetbuildhelpers
- duplicati
- edopro
- foundationdb (foundationdb73)
- foundationdb.debug (foundationdb73.debug)
- foundationdb.dev (foundationdb73.dev)
- foundationdb.lib (foundationdb73.lib)
- foundationdb.pythonsrc (foundationdb73.pythonsrc)
- fsharp
- gio-sharp
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man
- gtk-sharp-2_0
- gtk-sharp-3_0
- gtk-sharp-beans
- haxePackages.hxcs
- hyena
- jackett
- keepass
- keepass-charactercopy
- keepass-keeagent
- keepass-keepasshttp
- keepass-keepassrpc
- keepass-keetraytotp
- keepass-otpkeyprov
- keepass-qrcodeview
- midisheetmusic
- mission-planner
- mono (mono6)
- mono-addins
- mono4
- mono5
- natural-docs
- notify-sharp
- openraPackages_2019.engines.bleed
- openraPackages_2019.engines.playtest
- openra_2019 (openraPackages_2019.engines.release)
- openraPackages_2019.mods.ca
- openraPackages_2019.mods.d2
- openraPackages_2019.mods.dr
- openraPackages_2019.mods.gen
- openraPackages_2019.mods.kknd
- openraPackages_2019.mods.mw
- openraPackages_2019.mods.ra2
- openraPackages_2019.mods.raclassic
- openraPackages_2019.mods.rv
- openraPackages_2019.mods.sp
- openraPackages_2019.mods.ss
- openraPackages_2019.mods.ura
- openraPackages_2019.mods.yr
- owmods-cli
- owmods-gui
- picoscope
- prowlarr
- python312Packages.foundationdb73
- python312Packages.foundationdb73.dist
- python313Packages.foundationdb73
- python313Packages.foundationdb73.dist
- radarr
- renode
- renode-unstable
- slskd
- smuxi
- sparkleshare
- stalwart-mail
- subtitleedit
- syntex
- taglib-sharp
- wavefunctioncollapse
- webkit2-sharp
- whisparr

---
### `aarch64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- eddie
- msbuild
- networkminer
- roslyn
- spotlight-downloader

  :x: 11 packages failed to build:

- foundationdb (foundationdb73)
- foundationdb.debug (foundationdb73.debug)
- foundationdb.dev (foundationdb73.dev)
- foundationdb.lib (foundationdb73.lib)
- foundationdb.pythonsrc (foundationdb73.pythonsrc)
- mono5
- python312Packages.foundationdb73
- python312Packages.foundationdb73.dist
- python313Packages.foundationdb73
- python313Packages.foundationdb73.dist
- stalwart-mail

  :white_check_mark: 91 packages built:

- appindicator-sharp
- avrdudess
- bicep
- ckan
- convchain
- dbus-sharp-1_0
- dbus-sharp-2_0
- dbus-sharp-glib-1_0
- dbus-sharp-glib-2_0
- dotnetPackages.FuzzyLogicLibrary
- dotnetPackages.MaxMindDb
- dotnetPackages.MaxMindGeoIP2
- dotnetPackages.MonoAddins
- dotnetPackages.MonoNat
- dotnetPackages.NUnit (dotnetPackages.NUnit2)
- dotnetPackages.NUnit3
- dotnetPackages.NUnitConsole
- dotnetPackages.NUnitRunners
- dotnetPackages.NewtonsoftJson
- nuget (dotnetPackages.Nuget)
- dotnetPackages.OpenNAT
- dotnetPackages.Paket
- dotnetPackages.RestSharp
- dotnetPackages.SharpFont
- dotnetPackages.SharpZipLib
- dotnetPackages.SmartIrc4net
- dotnetPackages.StyleCopMSBuild
- dotnetPackages.StyleCopPlusMSBuild
- dotnetbuildhelpers
- duplicati
- edopro
- fsharp
- gio-sharp
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man
- gtk-sharp-2_0
- gtk-sharp-3_0
- gtk-sharp-beans
- haxePackages.hxcs
- hyena
- jackett
- keepass
- keepass-charactercopy
- keepass-keeagent
- keepass-keepasshttp
- keepass-keetraytotp
- keepass-otpkeyprov
- keepass-qrcodeview
- midisheetmusic
- mission-planner
- mono (mono6)
- mono-addins
- mono4
- natural-docs
- notify-sharp
- openraPackages_2019.engines.bleed
- openraPackages_2019.engines.playtest
- openra_2019 (openraPackages_2019.engines.release)
- openraPackages_2019.mods.ca
- openraPackages_2019.mods.d2
- openraPackages_2019.mods.dr
- openraPackages_2019.mods.gen
- openraPackages_2019.mods.kknd
- openraPackages_2019.mods.mw
- openraPackages_2019.mods.ra2
- openraPackages_2019.mods.raclassic
- openraPackages_2019.mods.rv
- openraPackages_2019.mods.sp
- openraPackages_2019.mods.ss
- openraPackages_2019.mods.ura
- openraPackages_2019.mods.yr
- owmods-cli
- owmods-gui
- prowlarr
- radarr
- slskd
- smuxi
- sparkleshare
- subtitleedit
- syntex
- taglib-sharp
- wavefunctioncollapse
- webkit2-sharp
- whisparr

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- eventstore
- msbuild
- roslyn
- spotlight-downloader

  :x: 7 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- jackett
- mono4
- mono5
- subtitleedit

  :white_check_mark: 35 packages built:

- bicep
- ckan
- dotnetPackages.FuzzyLogicLibrary
- dotnetPackages.MaxMindDb
- dotnetPackages.MaxMindGeoIP2
- dotnetPackages.MonoAddins
- dotnetPackages.MonoNat
- dotnetPackages.NUnit (dotnetPackages.NUnit2)
- dotnetPackages.NUnit3
- dotnetPackages.NUnitConsole
- dotnetPackages.NUnitRunners
- dotnetPackages.NewtonsoftJson
- nuget (dotnetPackages.Nuget)
- dotnetPackages.OpenNAT
- dotnetPackages.Paket
- dotnetPackages.RestSharp
- dotnetPackages.SharpFont
- dotnetPackages.SharpZipLib
- dotnetPackages.SmartIrc4net
- dotnetPackages.StyleCopMSBuild
- dotnetPackages.StyleCopPlusMSBuild
- dotnetbuildhelpers
- duplicati
- fsharp
- gtk-sharp-2_0
- haxePackages.hxcs
- hyena
- mission-planner
- mono (mono6)
- natural-docs
- owmods-cli
- prowlarr
- radarr
- smuxi
- whisparr

---
### `aarch64-darwin`

  :fast_forward: 5 packages marked as broken and skipped:

- mono4
- mono5
- msbuild
- roslyn
- spotlight-downloader

  :x: 4 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- subtitleedit

  :white_check_mark: 34 packages built:

- ckan
- dotnetPackages.FuzzyLogicLibrary
- dotnetPackages.MaxMindDb
- dotnetPackages.MaxMindGeoIP2
- dotnetPackages.MonoAddins
- dotnetPackages.MonoNat
- dotnetPackages.NUnit (dotnetPackages.NUnit2)
- dotnetPackages.NUnit3
- dotnetPackages.NUnitConsole
- dotnetPackages.NUnitRunners
- dotnetPackages.NewtonsoftJson
- nuget (dotnetPackages.Nuget)
- dotnetPackages.OpenNAT
- dotnetPackages.Paket
- dotnetPackages.RestSharp
- dotnetPackages.SharpFont
- dotnetPackages.SharpZipLib
- dotnetPackages.SmartIrc4net
- dotnetPackages.StyleCopMSBuild
- dotnetPackages.StyleCopPlusMSBuild
- dotnetbuildhelpers
- duplicati
- fsharp
- gtk-sharp-2_0
- haxePackages.hxcs
- hyena
- mission-planner
- mono (mono6)
- natural-docs
- owmods-cli
- prowlarr
- radarr
- smuxi
- whisparr
