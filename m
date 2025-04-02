From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: 2.6.13 -> 2.6.14
Date: Wed, 02 Apr 2025 20:03:51 +0000
Message-ID: <395526.c2773600141@nixpkgs.nixlore.dev>
In-Reply-To: <395526@nixpkgs.nixlore.dev>
References: <395526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395526#issuecomment-2773600141
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 395526`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- eddie

  :x: 1 package failed to build:

- connman-ncurses

  :white_check_mark: 28 packages built:

- CuboCore.coretoppings
- amnezia-vpn
- calyx-vpn
- connman
- connman-gtk
- connmanFull
- connman_dmenu
- crowbar
- crowbar.dist
- htb-toolkit
- ivpn-service
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-nm
- kdePackages.plasma-nm.debug
- kdePackages.plasma-nm.dev
- kdePackages.plasma-nm.devtools
- libsForQt5.plasma-nm (plasma5Packages.plasma-nm)
- namespaced-openvpn
- networkmanager-openvpn
- openvpn
- openvpn-auth-ldap
- pritunl-client
- protonvpn-cli_2
- protonvpn-cli_2.dist
- riseup-vpn

Edit: Looks to me like `connman-ncurses` was already failing to build without this PR. So nothing new here.
