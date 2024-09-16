From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frr: 10.0.1 -> 10.1
Date: Mon, 16 Sep 2024 09:32:27 +0000
Message-ID: <342259.c2352426103@nixpkgs.nixlore.dev>
In-Reply-To: <342259@nixpkgs.nixlore.dev>
References: <342259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342259#issuecomment-2352426103
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test is working again. Somehow IPv6 got picked as protocol for ICMP sometimes, while only OSPF for IPv4 should be tested.
