From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proposal for changes to NAT.
Date: Tue, 17 Dec 2024 13:51:59 +0000
Message-ID: <279629.c2548518670@nixpkgs.nixlore.dev>
In-Reply-To: <279629@nixpkgs.nixlore.dev>
References: <279629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279629#issuecomment-2548518670
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please take a look at the NixOS test introduced in #277016, specifically this part: https://github.com/NixOS/nixpkgs/blob/956c52bd47c2bb48d310b5c6845ac4b99f333b5b/nixos/tests/nat.nix#L250-L251
Does this explain why No 1. was only addressed for iptables? Is there a way to fix this? Feel free to also audit the rest of the test script and see if anything is missing.
