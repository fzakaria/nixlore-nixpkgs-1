From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] mono: 6.12.0.182 -> 6.14.1
Date: Mon, 19 May 2025 14:54:15 +0000
Message-ID: <408492.r2851066523@nixpkgs.nixlore.dev>
In-Reply-To: <408492@nixpkgs.nixlore.dev>
References: <408492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408492#pullrequestreview-2851066523
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good, no real difference with master right now :)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408492 --skip-package-regex .*foundationdb.*`

---
### `x86_64-linux`

  :fast_forward: 11 packages marked as broken and skipped:

- dbus-sharp-2_0
- dbus-sharp-glib-2_0
- eddie
- eventstore
- mono-addins
- mono4
- mono5
- msbuild
- networkminer
- roslyn
- spotlight-downloader

  :x: 1 package failed to build:

- snapdragon-profiler

  :white_check_mark: 109 packages built:

- _4d-minesweeper
- a-keys-path
- appindicator-sharp
- avrdudess
- bicep
- ckan
- convchain
- dbus-sharp-1_0
- dbus-sharp-glib-1_0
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
- fsharp
- gio-sharp
- godot3
- godot3-debug-server
- godot3-export-templates
- godot3-headless
- godot3-headless.dev
- godot3-headless.man
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man
- godot3-server
- godot3.dev
- godot3.man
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
- lorien
- material-maker
- midisheetmusic
- mission-planner
- mono (mono6)
- natural-docs
- notify-sharp
- oh-my-git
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
- radarr
- renode
- renode-unstable
- slskd
- smuxi
- sparkleshare
- subtitleedit
- syntex
- taglib-sharp
- vscode-extensions.ms-azuretools.vscode-bicep
- wavefunctioncollapse
- webkit2-sharp
- whisparr

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
