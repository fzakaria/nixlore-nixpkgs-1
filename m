From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add support for XDP setups
Date: Wed, 07 Feb 2024 08:17:47 +0000
Message-ID: <286596.c1931502007@nixpkgs.nixlore.dev>
In-Reply-To: <286596@nixpkgs.nixlore.dev>
References: <286596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286596#issuecomment-1931502007
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> run an eBPF program on your NIC

Nit: I believe almost no hardware supports doing that.  Certainly none of the cards that we've tested (mainly Intel cards).  

I see nothing wrong in the diffs.
