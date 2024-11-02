From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-firewall-tool: broken with nf_tables
Date: Sat, 02 Nov 2024 14:51:07 +0000
Message-ID: <353129.c2453013940@nixpkgs.nixlore.dev>
In-Reply-To: <353129@nixpkgs.nixlore.dev>
References: <353129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353129#issuecomment-2453013940
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is known, which is why nixos-firewall-tool is not added to system packages if you use nftables.

Given that 24.11 is close, I think we probably shouldn't backport it.
