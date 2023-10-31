From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Tue, 31 Oct 2023 18:48:44 +0000
Message-ID: <263359.c1787805041@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-1787805041
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FlyingWombat thanks for the informative note + explanation!  Agreed that this should probably not be closed yet.   I'm wondering why the behavior seemed to have changed between nixpkgs revisions.  Previously I did not have to set trusted interfaces or open any ports. 

I had only run into this issue with LXD, but just now tried libvirt after setting `network.nftables = true;` and have the same issue there too.
