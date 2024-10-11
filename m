From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Fri, 11 Oct 2024 09:56:39 +0000
Message-ID: <347805.c2407061812@nixpkgs.nixlore.dev>
In-Reply-To: <347805@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#issuecomment-2407061812
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where are nftables configuration and tpws? That's not all zapret, only nfqws+iptables config.

Nftables should work as per nixos compatibility between them (I have them, it works), no idea about tpws sadly. I was hoping on further improving this module when people actually ask for different implementations. For now, people with custom firewalls can set `configureFirewall = false` and do configuration themselves. And nfqws is what actually does the job, zapret binary is just a wrapper with configuration that sinked previous PR. This implementation actually works on NixOS systems. Hope I answered your question.
