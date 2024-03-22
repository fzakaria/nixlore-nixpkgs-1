From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Fri, 22 Mar 2024 22:03:00 +0000
Message-ID: <263359.c2015998431@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-2015998431
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the same change also broke NetworkManager Wi-Fi hotspot. Without DHCP port open on firewall, my Android phone will get stuck on “Obtaining IP address” and without DNS, it will report not being connected to the Internet.

Not sure if it is good idea to enable the ports on the `wlp2s0` interface used for hotspot, as the same interface is other times used for connecting to public Wi-Fi networks.
