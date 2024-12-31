From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ollama: 0.4.4 -> 0.4.5
Date: Tue, 31 Dec 2024 15:54:23 +0000
Message-ID: <369637.c2566553359@nixpkgs.nixlore.dev>
In-Reply-To: <369637@nixpkgs.nixlore.dev>
References: <369637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369637#issuecomment-2566553359
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369637`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- private-gpt
- private-gpt.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 37 packages failed to build:

- blender-hip
- das
- das.dist
- home-assistant-component-tests.ollama
- kak-tree-sitter
- libLAS
- libsForQt5.discover
- oterm
- oterm.dist
- protonmail-bridge-gui
- prowler
- prowler.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.transforms3d
- python312Packages.transforms3d.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.transforms3d
- python313Packages.transforms3d.dist
- sentry-native
- solc
- streamcontroller

  :white_check_mark: 150 packages built:

- antora-ui-default
- argc
- asdf-vm
- blender
- blendfarm
- bootc
- cargo-lambda
- checkstyle
- cli11
- clightning
- cloudflared
- cosmic-store
- databricks-cli
- dotbot
- dotbot.dist
- envision
- eslint_d
- faircamp
- flatpak
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- flatpak.debug
- flatpak.dev
- flatpak.devdoc
- flatpak.doc
- flatpak.installedTests
- flatpak.man
- flowblade
- fractal
- genpass
- gfold
- git-trim
- gnome-builder
- gnome-builder.devdoc
- gnome-software
- gummy
- imgproxy
- iptsd
- jbang
- jdt-language-server
- justbuild
- kak-tree-sitter-unwrapped
- kazumi
- kazumi.debug
- kazumi.pubcache
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- kdePackages.flatpak-kcm
- kdePackages.flatpak-kcm.debug
- kdePackages.flatpak-kcm.dev
- kdePackages.flatpak-kcm.devtools
- kicad
- kicad-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- libsForQt5.flatpak-kcm
- lilypond-unstable
- lilypond-unstable-with-fonts
- lms
- louvre
- louvre.dev
- malcontent-ui
- malcontent-ui.dev
- malcontent-ui.lib
- matomo
- matomo-beta
- megapixels
- micromamba
- monitor
- nextdns
- nezha-theme-admin
- noseyparker
- openusd
- osm2pgsql
- ostree
- ostree-full
- ostree-full.dev
- ostree-full.installedTests
- ostree-full.man
- ostree-rs-ext
- ostree.dev
- ostree.installedTests
- ostree.man
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-applications
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- peergos
- python312Packages.kicad
- python312Packages.langchain-ollama
- python312Packages.langchain-ollama.dist
- python312Packages.ollama
- python312Packages.ollama.dist
- python312Packages.openusd
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python313Packages.kicad
- python313Packages.ollama
- python313Packages.ollama.dist
- python313Packages.openusd
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- rednotebook
- rednotebook.dist
- remmina
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- soapui
- telepresence2
- tinygo
- torrenttools
- ueberzugpp
- vala-language-server
- wivrn
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-shana
- xdg-desktop-portal-xapp
- xdg-desktop-portal.installedTests
- xfce.catfish
- xfce.catfish.dist
- xfce.gigolo
- xfce.gigolo.dev
- xfce.parole
- xfce.parole.dev
- xfce.ristretto
- xfce.ristretto.dev
- xfce.xfce4-panel-profiles
- xfce.xfce4-taskmanager
- xfce.xfce4-taskmanager.dev
- xfce.xfce4-terminal
- xfce.xfce4-terminal.dev
- xfce.xfce4-volumed-pulse
- xfce.xfce4-volumed-pulse.dev
- xfce.xfmpc
- xfce.xfmpc.dev
- ytfzf
