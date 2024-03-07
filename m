From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.ensureProfiles.profiles.<name>.ipv4.ignore-auto-dns option does not work
Date: Thu, 07 Mar 2024 22:30:12 +0000
Message-ID: <291868.c1984654309@nixpkgs.nixlore.dev>
In-Reply-To: <291868@nixpkgs.nixlore.dev>
References: <291868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291868#issuecomment-1984654309
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think this is something that could be documented? We could add "Note that a domain can still ends up in /etc/resolv.conf when using resolvconf and other dhcp client such as the dhcpd which is enabled by default." to the setting.

Sure, feel free to do a pr adding it to `networking.useDHCP`/`networking.interfaces.<name>.useDHCP`
