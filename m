From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd: fails to acquire an IPv4 address
Date: Wed, 30 Oct 2024 20:04:57 +0000
Message-ID: <283628.c2448261176@nixpkgs.nixlore.dev>
In-Reply-To: <283628@nixpkgs.nixlore.dev>
References: <283628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283628#issuecomment-2448261176
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/284123 fixes this, through a bump to the latest release.

The fix is only halfway, though -- the `dhcpcd` bump allows the address to be acquired, but it's not necessarily what the server initially offers (go figure).

cc @yorickvP @jiegec
