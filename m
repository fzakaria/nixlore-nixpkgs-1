From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.1.0-unstable-2023-10-25 -> 4.1.10
Date: Thu, 08 Feb 2024 00:26:12 +0000
Message-ID: <287086.c1933164390@nixpkgs.nixlore.dev>
In-Reply-To: <287086@nixpkgs.nixlore.dev>
References: <287086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287086#issuecomment-1933164390
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 287086` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built:

- protonvpn-gui
- protonvpn-gui.dist
- python311Packages.proton-vpn-api-core
- python311Packages.proton-vpn-api-core.dist
- python311Packages.proton-vpn-connection
- python311Packages.proton-vpn-connection.dist
- python311Packages.proton-vpn-killswitch-network-manager
- python311Packages.proton-vpn-killswitch-network-manager.dist
- python311Packages.proton-vpn-logger
- python311Packages.proton-vpn-logger.dist
- python311Packages.proton-vpn-network-manager
- python311Packages.proton-vpn-network-manager-openvpn
- python311Packages.proton-vpn-network-manager-openvpn.dist
- python311Packages.proton-vpn-network-manager.dist
- python311Packages.proton-vpn-session
- python311Packages.proton-vpn-session.dist

---

It's working even with existing wireguard connection (tested on free account). When i ssh to my vps (say 10.0.0.1) and then run `wg show` it's giving me ProtonVPN IP.  Browser tests (webrtc, dns) verified it's working.

Thanks!
