From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Fails to detect nftables firewall mode
Date: Fri, 02 Feb 2024 18:26:24 +0000
Message-ID: <285676.c1924453751@nixpkgs.nixlore.dev>
In-Reply-To: <285676@nixpkgs.nixlore.dev>
References: <285676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285676#issuecomment-1924453751
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, I think we want to keep using the iptables fallback, until upstream decides that the new netlink mode is ready for prime time. Hopefully soon!

It is normal that when you use iptables-nft, you end up with rulesets named similar to the legacy iptables rulesets. It should be harmless though, although I agree it will be nice when we can get rid of the legacy things :)

For your ipv6 issues, if you need help the best bet is to email support@tailscale.com and see if it's a known issue or if they recognize what you're seeing.
