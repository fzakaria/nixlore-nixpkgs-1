From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] openvpn: 2.6.10 -> 2.6.12
Date: Tue, 20 Aug 2024 21:59:40 +0000
Message-ID: <335914.r2249165533@nixpkgs.nixlore.dev>
In-Reply-To: <335914@nixpkgs.nixlore.dev>
References: <335914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335914#pullrequestreview-2249165533
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Confirmed to work on both Linux aarch64 and x86_64, tests look good and OfBorg is happy. Let's merge.

Result of `nixpkgs-review pr 335914` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- maui-shell

  28 packages built:

- CuboCore.coretoppings
- calyx-vpn
- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connman_dmenu
- crowbar
- crowbar.dist
- networkmanager-openvpn (gnome.networkmanager-openvpn)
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
- openvpn
- openvpn-auth-ldap
- pritunl-client
- protonvpn-cli_2
- protonvpn-cli_2.dist
- riseup-vpn

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
