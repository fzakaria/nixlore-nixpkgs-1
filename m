From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Tue, 05 Dec 2023 00:04:00 +0000
Message-ID: <267259.r1763652691@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#pullrequestreview-1763652691
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks very good, highly impressive!
A few systematic issues, but those are trivially resolved.

Result of `nixpkgs-review pr 267259` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  48 packages built:

- protonvpn-gui
- protonvpn-gui.dist
- protonvpn-gui_legacy
- protonvpn-gui_legacy.dist
- python310Packages.proton-core
- python310Packages.proton-core.dist
- python310Packages.proton-keyring-linux
- python310Packages.proton-keyring-linux-secretservice
- python310Packages.proton-keyring-linux-secretservice.dist
- python310Packages.proton-keyring-linux.dist
- python310Packages.proton-vpn-api-core
- python310Packages.proton-vpn-api-core.dist
- python310Packages.proton-vpn-connection
- python310Packages.proton-vpn-connection.dist
- python310Packages.proton-vpn-killswitch
- python310Packages.proton-vpn-killswitch-network-manager
- python310Packages.proton-vpn-killswitch-network-manager.dist
- python310Packages.proton-vpn-killswitch.dist
- python310Packages.proton-vpn-logger
- python310Packages.proton-vpn-logger.dist
- python310Packages.proton-vpn-network-manager
- python310Packages.proton-vpn-network-manager-openvpn
- python310Packages.proton-vpn-network-manager-openvpn.dist
- python310Packages.proton-vpn-network-manager.dist
- python310Packages.proton-vpn-session
- python310Packages.proton-vpn-session.dist
- python311Packages.proton-core
- python311Packages.proton-core.dist
- python311Packages.proton-keyring-linux
- python311Packages.proton-keyring-linux-secretservice
- python311Packages.proton-keyring-linux-secretservice.dist
- python311Packages.proton-keyring-linux.dist
- python311Packages.proton-vpn-api-core
- python311Packages.proton-vpn-api-core.dist
- python311Packages.proton-vpn-connection
- python311Packages.proton-vpn-connection.dist
- python311Packages.proton-vpn-killswitch
- python311Packages.proton-vpn-killswitch-network-manager
- python311Packages.proton-vpn-killswitch-network-manager.dist
- python311Packages.proton-vpn-killswitch.dist
- python311Packages.proton-vpn-logger
- python311Packages.proton-vpn-logger.dist
- python311Packages.proton-vpn-network-manager
- python311Packages.proton-vpn-network-manager-openvpn
- python311Packages.proton-vpn-network-manager-openvpn.dist
- python311Packages.proton-vpn-network-manager.dist
- python311Packages.proton-vpn-session
- python311Packages.proton-vpn-session.dist

- [x] package path fits guidelines
- [x] package name fits guidelines
- [ ] package version fits guidelines
- [x] package builds on ARCHITECTURE
- [x] executables tested on ARCHITECTURE
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [ ] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched using the appropriate function
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

Please `chmod -x` the following files:
```
protonvpn-gui/share/pixmaps/proton-vpn-logo.svg
protonvpn-gui/share/applications/protonvpn-app.desktop
protonvpn-gui_legacy/lib/python3.11/site-packages/protonvpn_gui/assets/icons/plus-server.png
```
