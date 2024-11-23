From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: crowdsec firewall bouncer
Date: Sat, 23 Nov 2024 14:42:56 +0000
Message-ID: <358457.c2495501255@nixpkgs.nixlore.dev>
In-Reply-To: <358457@nixpkgs.nixlore.dev>
References: <358457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358457#issuecomment-2495501255
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Note that both `crowdsec-firewall-bouncer-iptables` and `crowdsec-firewall-bouncer-nftables` are currently missing from nixpkgs)

--- 

Open issues:
- `crowdsec-firewall-bouncer-iptables`: #279874
- `crowdsec-firewall-bouncer-nftables`: N/A

I think it would make more sense as a single package though (e.g. `crowdsec-firewall-bouncer`)
