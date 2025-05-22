From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 22 May 2025 20:21:35 +0000
Message-ID: <361571.c2902457179@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2902457179
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @evilbulgarian, so I added the option `services.pihole-ftl.useDnsmasqConfig` which is essentially for the purpose of migrating from plain dnsmasq.
> 
> It'll merge `services.dnsmasq.settings` into your pihole options. It's not perfect, because pihole generates some dnsmasq config of its own, which may cause it to fall over and complain about duplicate options.
> 
> So you might have to disable a line or two in your dnsmasq settings to make it happy.
> 
> The pihole GUI probably won't be fully accurate because it pulls from pihole.toml, but everything should still work just fine.
> 
> We could probably spend some time getting the imported dnsmasq settings to play nice with pihole's generated config, but that could be left as a later improvement.

nice great to see you already thought of it! will test it out.
