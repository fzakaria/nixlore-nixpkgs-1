From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.nvarner.typst-lsp: fix hash
Date: Wed, 13 Dec 2023 10:17:05 +0000
Message-ID: <273385.c1853634920@nixpkgs.nixlore.dev>
In-Reply-To: <273385@nixpkgs.nixlore.dev>
References: <273385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273385#issuecomment-1853634920
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
b5ff56aec743b9c83609fc0e26a6c439ee27f0df is the first bad commit
commit b5ff56aec743b9c83609fc0e26a6c439ee27f0df
Merge: 7c846b760dc0 84536849e642
Author: github-actions[bot] <41898282+github-actions[bot]@users.noreply.github.com>
Date:   Sun Dec 10 00:02:18 2023 +0000

    Merge master into staging-next

 pkgs/applications/audio/ladspa-sdk/default.nix     |    2 +
 pkgs/applications/audio/vgmstream/default.nix      |    4 +-
 pkgs/applications/blockchains/oxen/default.nix     |   67 -
 pkgs/applications/editors/setzer/default.nix       |    4 +-
 .../editors/vscode/extensions/default.nix          |    4 +-
 pkgs/applications/graphics/openboard/default.nix   |   14 +-
 pkgs/applications/misc/girara/default.nix          |    4 +-
 pkgs/applications/misc/hugo/default.nix            |    6 +-
 pkgs/applications/misc/tippecanoe/default.nix      |    4 +-
 .../networking/cluster/kaniko/default.nix          |    4 +-
 .../networking/cluster/openshift/default.nix       |    9 +-
 .../instant-messengers/webex/default.nix           |    6 +-
 .../networking/mailreaders/neomutt/default.nix     |   13 +-
 pkgs/applications/office/homebank/default.nix      |    4 +-
 .../version-management/deepgit/default.nix         |    4 +-
 pkgs/applications/video/mpv/scripts/buildLua.nix   |   30 +-
 pkgs/applications/video/mpv/scripts/default.nix    |    2 +-
 pkgs/applications/video/mpv/scripts/uosc.nix       |   50 +-
 pkgs/by-name/br/bruno/package.nix                  |    4 +-
 pkgs/by-name/de/debianutils/package.nix            |    4 +-
 pkgs/by-name/fr/framework-system-tools/Cargo.lock  | 1312 --------------------
 pkgs/by-name/fr/framework-system-tools/package.nix |   45 -
 pkgs/by-name/fr/framework-tool/package.nix         |    4 +-
 pkgs/by-name/tr/trealla/package.nix                |    4 +-
 pkgs/by-name/ux/uxn/package.nix                    |    6 +-
 pkgs/by-name/vi/vimix-cursors/package.nix          |   55 +
 pkgs/development/interpreters/wamr/default.nix     |   12 +-
 .../development/libraries/clucene-core/default.nix |   35 -
 pkgs/development/libraries/clucene-core/gcc6.patch |  146 ---
 .../python-modules/bugwarrior/default.nix          |    2 +-
 .../python-modules/jsbeautifier/default.nix        |    4 +-
 .../python-modules/labelbox/default.nix            |    4 +-
 .../development/python-modules/logbook/default.nix |    4 +-
 .../python-modules/protonup-ng/default.nix         |    3 +-
 pkgs/development/tools/ginkgo/default.nix          |    4 +-
 .../tools/language-servers/typst-lsp/Cargo.lock    | 1107 ++++++++---------
 .../tools/language-servers/typst-lsp/default.nix   |    6 +-
 pkgs/development/tools/misc/runme/default.nix      |    6 +-
 pkgs/development/tools/misc/slint-lsp/default.nix  |    6 +-
 pkgs/development/tools/nwjs/default.nix            |  163 ++-
 pkgs/development/tools/pyenv/default.nix           |    4 +-
 pkgs/development/tools/vultr-cli/default.nix       |    6 +-
 pkgs/games/unciv/default.nix                       |    4 +-
 pkgs/os-specific/linux/kernel/common-config.nix    |   34 +-
 pkgs/os-specific/linux/nvidia-x11/default.nix      |    6 +-
 pkgs/servers/plex/raw.nix                          |    6 +-
 pkgs/servers/snac2/default.nix                     |    4 +-
 pkgs/tools/misc/wakapi/default.nix                 |    6 +-
 pkgs/tools/security/libmodsecurity/default.nix     |    4 +-
 pkgs/tools/security/vals/default.nix               |    6 +-
 pkgs/tools/system/zenith/Cargo.lock                | 1057 ++++++++--------
 pkgs/tools/system/zenith/default.nix               |    8 +-
 pkgs/top-level/aliases.nix                         |    3 +
 pkgs/top-level/all-packages.nix                    |   10 +-
 54 files changed, 1403 insertions(+), 2922 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/oxen/default.nix
 delete mode 100644 pkgs/by-name/fr/framework-system-tools/Cargo.lock
 delete mode 100644 pkgs/by-name/fr/framework-system-tools/package.nix
 create mode 100644 pkgs/by-name/vi/vimix-cursors/package.nix
 delete mode 100644 pkgs/development/libraries/clucene-core/default.nix
 delete mode 100644 pkgs/development/libraries/clucene-core/gcc6.patch
```
