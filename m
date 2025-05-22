From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 22 May 2025 13:21:56 +0000
Message-ID: <361571.c2901212248@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2901212248
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @williamvds for this great work! Not sure if its possible with pihole, but since this is suppose to be a replacement for dnsmasq, would it be possible to have the nixos configuration be similar? Currently I use dnsmasq to configure my local network across multiple vlans and other more advanced options exposed. Does pihole have a minimal set of addons to dnsmasq.conf if so we can maybe merge how dnsmasq nixos module configures dhcp / dns and add the pihole bits that way it would be easier for people to migrate from dnsmasq setup to pihole. Just a thought. Thanks again.
