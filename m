From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: add support nftables backend
Date: Wed, 06 Aug 2025 04:55:24 +0000
Message-ID: <424422.c3157401131@nixpkgs.nixlore.dev>
In-Reply-To: <424422@nixpkgs.nixlore.dev>
References: <424422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424422#issuecomment-3157401131
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@limwa What if we change priorities `firewall_backend_priority` from `['nftables', 'iptables']` to `['iptables', 'nftables']`?
Do have libvirt automatically creating iptables rules?
