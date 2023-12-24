From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.20 -> 9.18.21
Date: Sun, 24 Dec 2023 22:48:37 +0000
Message-ID: <275800.r1795628412@nixpkgs.nixlore.dev>
In-Reply-To: <275800@nixpkgs.nixlore.dev>
References: <275800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275800#pullrequestreview-1795628412
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 275800` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  53 packages built:

- acme-sh
- asn
- autofs5
- bashSnippets
- bind
- bind.dev
- dig (bind.dnsutils ,dig.dev ,dig.dnsutils ,dig.host ,dig.lib ,dig.man ,dnsutils ,dnsutils.dev ,dnsutils.dnsutils ,dnsutils.host ,dnsutils.lib ,dnsutils.man)
- host (bind.host ,host.dev ,host.dnsutils ,host.host ,host.lib ,host.man)
- bind.lib
- bind.man
- blueberry
- check-wmiplus
- checkSSLCert
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.nemo
- cinnamon.nemo-fileroller
- cinnamon.nemo-python
- cinnamon.nemo-with-extensions
- cinnamon.nemo.dev
- cinnamon.pix
- cinnamon.warpinator
- cinnamon.xapp
- cinnamon.xapp.dev
- cinnamon.xreader
- cinnamon.xviewer
- dwm-status
- freeipa
- gnome.gnome-nettool
- hw-probe
- hypnotix
- inxi
- librenms
- lightdm-slick-greeter
- monitoring-plugins
- nmapsi4
- python310Packages.xapp
- python311Packages.xapp
- sssd
- sticky
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- testssl
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- twa
- wsl-vpnkit
- xed-editor
- xplayer

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
