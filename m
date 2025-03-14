From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.28 -> 9.20.6
Date: Fri, 14 Mar 2025 13:35:07 +0000
Message-ID: <377339.c2724731755@nixpkgs.nixlore.dev>
In-Reply-To: <377339@nixpkgs.nixlore.dev>
References: <377339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377339#issuecomment-2724731755
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 377339`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 58 packages built:

- acme-sh
- asn
- autofs5
- bashSnippets
- bind
- bind.dev
- dig (bind.dnsutils, dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man, dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- blueberry
- cinnamon-common
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dwm-status
- freeipa
- gnome-nettool
- hw-probe
- hypnotix
- inxi
- lbd
- librenms
- lightdm-slick-greeter
- monitoring-plugins
- nagiosPlugins.check_ssl_cert
- nagiosPlugins.check_wmi_plus
- nemo
- nemo-fileroller
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nmapsi4
- pix
- python312Packages.python-xapp
- python313Packages.python-xapp
- sssd
- sticky
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- testssl
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- warpinator
- wsl-vpnkit
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xreader
- xviewer

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 57 packages built:

- acme-sh
- asn
- autofs5
- bashSnippets
- bind
- bind.dev
- dig (bind.dnsutils, dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man, dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- blueberry
- cinnamon-common
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- cinnamon-session
- dwm-status
- freeipa
- gnome-nettool
- hw-probe
- hypnotix
- inxi
- lbd
- librenms
- lightdm-slick-greeter
- monitoring-plugins
- nagiosPlugins.check_ssl_cert
- nemo
- nemo-fileroller
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nemo.dev
- nmapsi4
- pix
- python312Packages.python-xapp
- python313Packages.python-xapp
- sssd
- sticky
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- testssl
- themechanger
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- warpinator
- wsl-vpnkit
- xapp
- xapp.dev
- xdg-desktop-portal-xapp
- xed-editor
- xreader
- xviewer

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- lbd
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  :x: 1 package failed to build:

- nmapsi4

  :white_check_mark: 13 packages built:

- acme-sh
- asn
- bind
- bind.dev
- dig (bind.dnsutils, dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man, dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- darwin.linux-builder (darwin.linux-builder-x86_64)
- inxi
- nagiosPlugins.check_ssl_cert
- testssl
- twa

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- lbd
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references

  :x: 1 package failed to build:

- nmapsi4

  :white_check_mark: 14 packages built:

- acme-sh
- asn
- bind
- bind.dev
- dig (bind.dnsutils, dig.dev, dig.dnsutils, dig.host, dig.lib, dig.man, dnsutils, dnsutils.dev, dnsutils.dnsutils, dnsutils.host, dnsutils.lib, dnsutils.man)
- host (bind.host, host.dev, host.dnsutils, host.host, host.lib, host.man)
- bind.lib
- bind.man
- darwin.linux-builder
- darwin.linux-builder-x86_64
- inxi
- nagiosPlugins.check_ssl_cert
- testssl
- twa
