From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electron apps to be built from source
Date: Mon, 18 Mar 2024 15:54:05 +0000
Message-ID: <296939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296939
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until recently, it was non-trivial to build Electron-based apps from source (see #46382). I gather the situation has now improved and these packages can be revisited.

- [ ] [`arduino-ide`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ar/arduino-ide/package.nix) currently packaged from AppImage
- ~~`authy`~~ has been removed from Nixpkgs
- ~~[`bilibili`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bi/bilibili/package.nix)~~ currently packaged from `.deb`, little hope for building from source
- ~~[`breitbandmessung`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/br/breitbandmessung/package.nix)~~ proprietary, no source available
- [ ] [`camunda-modeler`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ca/camunda-modeler/package.nix) currently packaged from binary tarball
- ~~[`clockify`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cl/clockify/package.nix)~~ proprietary, no source available
- [ ] [`cypress`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/cy/cypress/package.nix) currently packaged from binary tarball
- ~~[`code-cursor`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/code-cursor/package.nix)~~ proprietary, no source available
- ~~`electronplayer`~~ was packaged from AppImage, but has been removed from Nixpkgs
- ~~`etcher`~~ was packaged from `.deb`, but has been removed from Nixpkgs
- [x] `feishin` was packaged from binary tarball
- [x] `figma-linux` was packaged from `.deb`
- [ ] [`filen-desktop`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fi/filen-desktop/package.nix) currently packaged from AppImage
- ~~[`flexoptix-app`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/fl/flexoptix-app/package.nix)~~ proprietary, no source available
- [x] `freetube` was packaged from AppImage
- [ ] [`hakuneko`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ha/hakuneko/package.nix) currently packaged from `.deb`
- [ ] [`headset`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/he/headset/package.nix) currently packaged from `.deb`
- [ ] [`itch`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/it/itch/package.nix) currently packaged from binary tarball
- [x] `logseq` was packaged from AppImage, removed from Nixpkgs, then re-packaged from source
- [ ] [`mailspring`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ma/mailspring/linux.nix) currently packaged from `.deb`
- [x] `mattermost-desktop` was packaged from binary tarball
- ~~[`morgen`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/morgen/package.nix)~~ proprietary, no source available
- ~~[`nix-tour-unstable`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nix-tour/package.nix)~~ appears to be a web app which is just wrapped with Electron for convenience
- ~~`obinskit`~~ has been removed from Nixpkgs
- ~~[`obsidian`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ob/obsidian/package.nix)~~ proprietary, no source available
- [ ] [`p3x-onenote`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/p3/p3x-onenote/package.nix) currently packaged from AppImage
- ~~[`pocket-casts`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/po/pocket-casts/package.nix)~~ appears to be a web app which is just wrapped with Electron for convenience
- ~~[`pritunl-client`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/pritunl-client/package.nix)~~ proprietary, appears to be a web app which is just wrapped with Electron for convenience
- [ ] [`pulsar`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pu/pulsar/package.nix) currently packaged from binary tarball
- [ ] [`revolt-desktop`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/re/revolt-desktop/package.nix) currently packaged from AppImage
- ~~[`roam-research`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ro/roam-research/linux.nix)~~ proprietary, no source available
- ~~[`slack`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sl/slack/package.nix)~~ proprietary, no source available
- ~~[`spotify`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sp/spotify/linux.nix)~~ proprietary, no source available
- [ ] [`standardnotes`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/st/standardnotes/package.nix) currently packaged from `.deb`
- [ ] [`stretchly`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/st/stretchly/package.nix) currently packaged from binary tarball
- [x] `super-productivity` was packaged from AppImage
- ~~`teleprompter`~~ was packaged from binary tarball, but has been removed from Nixpkgs
- ~~[`termius`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/te/termius/package.nix)~~ proprietary, no source available
- [ ] [`terra-station`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/te/terra-station/package.nix) currently packaged from `.deb`
- [ ] [`thedesk`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/th/thedesk/package.nix) currently packaged from `.deb`
- [x] `threema-desktop` was packaged from `.deb`
- [x] `tidal-hifi` was packaged from `.deb`
- ~~[`todoist`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/to/todoist-electron/package.nix)~~ proprietary, no source available
- [ ] [`trilium-desktop`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/trilium/desktop.nix) currently packaged from binary tarball
- [ ] [`tutanota-desktop`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/tu/tutanota-desktop/package.nix) currently just uses AppImage
- [ ] [`uhk-agent`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/uh/uhk-agent/package.nix) currently packaged from AppImage
- ~~[`vscode`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscode.nix)~~ proprietary
- [ ] [`vscodium`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscodium.nix) currently packaged from binary tarball
- ~~[`windsurf`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/wi/windsurf/package.nix)~~ proprietary, no source available
- [ ] [`wire-desktop`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/wi/wire-desktop/package.nix) currently packaged from `.deb`
- ~~`yesplaymusic`~~ was packaged from `.deb`, but has been removed from Nixpkgs

See also #295770 re: updating some of these packages and #17073 re: building Electron itself from source.
See also #291051 re: enabling Ozone globally.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296939
