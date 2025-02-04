From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: add libpcap to the bpftrace dependencies
Date: Tue, 04 Feb 2025 13:27:47 +0000
Message-ID: <379343.c2633927755@nixpkgs.nixlore.dev>
In-Reply-To: <379343@nixpkgs.nixlore.dev>
References: <379343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379343#issuecomment-2633927755
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no problem adding libpcap but it'd be great to write why in the commit message at least
(e.g. "libpcap is required to enable skb output, which allows dumping sk_buff data to PCAP files")

EDIT: also a test to nixos/tests/bpf.nix that skboutput() works would be great if you intend to rely on it being available
