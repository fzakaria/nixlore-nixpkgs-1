From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clash-verge: security warning
Date: Sat, 26 Apr 2025 10:04:14 +0000
Message-ID: <401988.c2832008249@nixpkgs.nixlore.dev>
In-Reply-To: <401988@nixpkgs.nixlore.dev>
References: <401988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401988#issuecomment-2832008249
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the actual security issue is yet undisclosed and unconfirmed. However, clash-verge-rev runs with worryingly root privileges so I think it would be prudent to preemptively mark this as insecure.

Note that original issue author is maintainer of clash-verge-rev in Nixpkgs.
