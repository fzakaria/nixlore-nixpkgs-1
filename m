From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Mon, 18 Dec 2023 06:03:22 +0000
Message-ID: <275126.r1785884754@nixpkgs.nixlore.dev>
In-Reply-To: <275126@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#pullrequestreview-1785884754
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you split cd362006aced83af980799675184b668ac7cdb04 into two; one that refactors and one that does the actual change? It's hard to tell what it does.

The part pertaining the firewall tool looks pretty good to me though. I can't really review the nftables firewall change; if you want this merged quickly, do those in a separate PR.
